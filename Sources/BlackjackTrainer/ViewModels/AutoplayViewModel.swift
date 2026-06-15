import Observation
import Foundation

enum AutoplaySpeed: String, CaseIterable {
    case slow = "Slow"
    case medium = "Medium"
    case fast = "Fast"

    var nanoseconds: UInt64 {
        switch self {
        case .slow:   return 1_500_000_000
        case .medium: return   700_000_000
        case .fast:   return   250_000_000
        }
    }
}

@Observable
final class AutoplayViewModel {
    var speed: AutoplaySpeed = .medium
    var isRunning: Bool = false
    var annotation: String = "Press Start to begin AI play"
    var handsPlayed: Int = 0
    var playerHand: Hand = Hand()
    var dealerHand: Hand = Hand()
    var bankroll: Double = 1000
    var currentBet: Double = 0

    private var countingEngine: CountingEngine = CountingEngine(system: .hiLo, deckCount: 6)
    private var shoe: Shoe = {
        var s = Shoe(deckCount: 6)
        s.shuffle()
        return s
    }()
    private let minBet: Double = 10
    private let rules = GameRules.standard

    private var loopTask: Task<Void, Never>?

    // MARK: - Public interface

    func start() {
        guard !isRunning else { return }
        isRunning = true
        loopTask = Task { [weak self] in
            await self?.runLoop()
        }
    }

    func stop() {
        loopTask?.cancel()
        loopTask = nil
        isRunning = false
        annotation = "Stopped after \(handsPlayed) hands"
    }

    func setSpeed(_ newSpeed: AutoplaySpeed) {
        speed = newSpeed
    }

    // MARK: - Main autoplay loop

    @MainActor
    private func runLoop() async {
        while !Task.isCancelled {
            // --- Shoe check ---
            if shoe.penetration > 0.75 {
                shoe.reset()
                countingEngine = CountingEngine(system: .hiLo, deckCount: 6)
                annotation = "Shuffle — new shoe"
                try? await Task.sleep(nanoseconds: speed.nanoseconds)
                if Task.isCancelled { break }
            }

            // --- Bet phase ---
            let tc = countingEngine.trueCount
            let bet = BetSizing.recommended(trueCount: tc, minBet: minBet)
            currentBet = bet
            let mult = Int(bet / minBet)
            annotation = "TC: \(tcLabel(tc)) → betting \(mult)× min ($\(Int(bet)))"
            try? await Task.sleep(nanoseconds: speed.nanoseconds)
            if Task.isCancelled { break }

            // --- Deal phase ---
            playerHand = Hand()
            dealerHand = Hand()

            // p1 face-up, d1 face-up, p2 face-up, d2 face-down
            guard
                let p1 = shoe.deal(),
                var d1 = shoe.deal(),
                let p2 = shoe.deal(),
                var d2 = shoe.deal()
            else { break }

            d2.isFaceDown = true
            d1.isFaceDown = false

            playerHand.add(p1)
            dealerHand.add(d1)
            playerHand.add(p2)
            dealerHand.add(d2)
            playerHand.bet = bet

            // Count visible cards
            countingEngine.addCard(p1)
            countingEngine.addCard(d1)
            countingEngine.addCard(p2)
            // d2 is face-down — don't count yet

            annotation = "Dealt: player \(handDisplay(playerHand)) | dealer \(cardDisplay(d1)) + [?]"
            try? await Task.sleep(nanoseconds: speed.nanoseconds)
            if Task.isCancelled { break }

            // --- Player decision loop ---
            var canDouble = (playerHand.cards.count == 2)
            var playerBust = false
            var didSurrender = false
            let playerBlackjack = playerHand.isBlackjack

            if !playerBlackjack {
                playerLoop: while true {
                    let action = BasicStrategy.action(
                        playerHand: playerHand,
                        dealerUpcard: d1,
                        canDouble: canDouble,
                        canSurrender: rules.surrenderAllowed
                    )

                    switch action {
                    case .stand:
                        annotation = "Player stands at \(playerHand.total)"
                        try? await Task.sleep(nanoseconds: speed.nanoseconds)
                        if Task.isCancelled { break playerLoop }
                        break playerLoop

                    case .hit:
                        guard let newCard = shoe.deal() else { break playerLoop }
                        playerHand.add(newCard)
                        countingEngine.addCard(newCard)
                        canDouble = false
                        annotation = "Player hits → \(cardDisplay(newCard)) | total \(playerHand.total)"
                        try? await Task.sleep(nanoseconds: speed.nanoseconds)
                        if Task.isCancelled { break playerLoop }
                        if playerHand.isBust {
                            annotation = "Player busts at \(playerHand.total)"
                            playerBust = true
                            break playerLoop
                        }

                    case .doubleDown:
                        guard let newCard = shoe.deal() else { break playerLoop }
                        currentBet = bet * 2
                        playerHand.bet = currentBet
                        playerHand.add(newCard)
                        countingEngine.addCard(newCard)
                        annotation = "Player doubles → \(cardDisplay(newCard)) | total \(playerHand.total)"
                        try? await Task.sleep(nanoseconds: speed.nanoseconds)
                        if Task.isCancelled { break playerLoop }
                        if playerHand.isBust { playerBust = true }
                        break playerLoop

                    case .split:
                        // Simplified: treat split as a hit for autoplay purposes
                        guard let newCard = shoe.deal() else { break playerLoop }
                        playerHand.add(newCard)
                        countingEngine.addCard(newCard)
                        canDouble = false
                        annotation = "Player splits/hits → \(cardDisplay(newCard)) | total \(playerHand.total)"
                        try? await Task.sleep(nanoseconds: speed.nanoseconds)
                        if Task.isCancelled { break playerLoop }
                        if playerHand.isBust {
                            playerBust = true
                            break playerLoop
                        }

                    case .surrender:
                        annotation = "Player surrenders (lose half bet)"
                        bankroll -= currentBet / 2
                        handsPlayed += 1
                        didSurrender = true
                        try? await Task.sleep(nanoseconds: speed.nanoseconds)
                        break playerLoop
                    }
                }
            } else {
                annotation = "Player BLACKJACK!"
                try? await Task.sleep(nanoseconds: speed.nanoseconds)
                if Task.isCancelled { break }
            }

            if Task.isCancelled { break }
            if didSurrender { continue }   // skip dealer phase, go to next hand

            // --- Dealer phase ---
            // Reveal hole card
            if let idx = dealerHand.cards.firstIndex(where: { $0.isFaceDown }) {
                dealerHand.revealCard(at: idx)
                countingEngine.addCard(dealerHand.cards[idx])
            }

            let dealerAI = DealerAI(rules: rules)
            if !playerBust && !playerBlackjack {
                while dealerAI.shouldHit(hand: dealerHand) {
                    guard let dCard = shoe.deal() else { break }
                    dealerHand.add(dCard)
                    countingEngine.addCard(dCard)
                    annotation = "Dealer hits → \(cardDisplay(dCard)) | total \(dealerHand.total)"
                    try? await Task.sleep(nanoseconds: speed.nanoseconds / 2)
                    if Task.isCancelled { break }
                }
            }
            if Task.isCancelled { break }

            // --- Settle ---
            let delta = calcPayout(playerHand: playerHand, dealerHand: dealerHand, bet: currentBet, isBlackjack: playerBlackjack)
            bankroll += delta
            handsPlayed += 1

            if delta > 0 {
                annotation = "Win +$\(Int(delta)) | Bankroll: $\(Int(bankroll))"
            } else if delta < 0 {
                annotation = "Lose $\(Int(-delta)) | Bankroll: $\(Int(bankroll))"
            } else {
                annotation = "Push | Bankroll: $\(Int(bankroll))"
            }

            try? await Task.sleep(nanoseconds: speed.nanoseconds)
            if Task.isCancelled { break }
        }

        isRunning = false
    }

    // MARK: - Payout (inline, no access to PayoutCalculator rules)

    private func calcPayout(playerHand: Hand, dealerHand: Hand, bet: Double, isBlackjack: Bool) -> Double {
        // Player blackjack vs no dealer blackjack
        if isBlackjack {
            if dealerHand.isBlackjack { return 0 }           // push
            return bet * 1.5                                  // blackjack pays 3:2
        }
        if playerHand.isBust { return -bet }
        if dealerHand.isBust { return bet }
        if playerHand.total > dealerHand.total { return bet }
        if playerHand.total < dealerHand.total { return -bet }
        return 0                                              // push
    }

    // MARK: - Display helpers

    private func tcLabel(_ tc: Double) -> String {
        let rounded = Int(tc.rounded())
        return rounded >= 0 ? "+\(rounded)" : "\(rounded)"
    }

    private func cardDisplay(_ card: Card) -> String {
        card.isFaceDown ? "[?]" : "\(card.rank.displayName)\(card.suit.symbol)"
    }

    private func handDisplay(_ hand: Hand) -> String {
        hand.cards.map { cardDisplay($0) }.joined(separator: " ")
    }
}
