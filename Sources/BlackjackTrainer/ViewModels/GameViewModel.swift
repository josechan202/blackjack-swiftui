import Observation

@Observable
final class GameViewModel {
    var shoe: Shoe
    var playerHand = Hand()
    var dealerHand = Hand()
    var phase: GamePhase = .betting
    var player: PlayerState
    let rules: GameRules
    let countingVM: CountingViewModel
    let heatVM: HeatViewModel

    enum GamePhase { case betting, playerTurn, dealerTurn, roundComplete }

    struct PlayerState { var bankroll: Double = 1000; var bet: Double = 0 }

    init(rules: GameRules = .standard, countingVM: CountingViewModel, heatVM: HeatViewModel) {
        self.rules = rules
        self.shoe = Shoe(deckCount: rules.deckCount)
        self.player = PlayerState()
        self.countingVM = countingVM
        self.heatVM = heatVM
        self.shoe.shuffle()
    }

    func placeBet(_ amount: Double) {
        player.bet = amount
        heatVM.reportBet(minBet: rules.minBet, currentBet: amount)
    }

    func dealInitialCards() {
        playerHand = Hand()
        dealerHand = Hand()
        let isDealer = [false, true, false, true]
        let faceDown = [false, false, false, true]
        for i in 0..<4 {
            guard var card = shoe.deal() else { return }
            if faceDown[i] { card.isFaceDown = true }
            if isDealer[i] { dealerHand.add(card) } else { playerHand.add(card) }
            countingVM.addCard(card)
        }
        playerHand.bet = player.bet
        phase = .playerTurn
    }

    func hit() {
        guard phase == .playerTurn, let card = shoe.deal() else { return }
        playerHand.add(card)
        countingVM.addCard(card)
        if playerHand.isBust { endPlayerTurn() }
    }

    func stand() { endPlayerTurn() }

    private func endPlayerTurn() {
        // Reveal dealer hole card
        if let idx = dealerHand.cards.firstIndex(where: { $0.isFaceDown }) {
            dealerHand.revealCard(at: idx)
            countingVM.addCard(dealerHand.cards[idx])
        }
        phase = .dealerTurn
        runDealerAI()
    }

    private func runDealerAI() {
        let ai = DealerAI(rules: rules)
        while ai.shouldHit(hand: dealerHand) {
            guard let card = shoe.deal() else { break }
            dealerHand.add(card)
            countingVM.addCard(card)
        }
        settleRound()
    }

    private func settleRound() {
        let calc = PayoutCalculator(rules: rules)
        let (_, amount) = calc.payout(playerHand: playerHand, dealerHand: dealerHand)
        player.bankroll += amount
        heatVM.reportResult(won: amount > 0)
        phase = .roundComplete

        if shoe.penetration >= rules.penetration || heatVM.state.shuffleUpForced {
            shoe.reset()
            countingVM.reset()
            heatVM.reset()
        }
    }

    func newRound() { phase = .betting; player.bet = 0 }
}
