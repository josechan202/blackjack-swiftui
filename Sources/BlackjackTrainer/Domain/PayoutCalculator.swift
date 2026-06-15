import Foundation

enum HandOutcome { case win, lose, push, blackjack, surrender }

struct PayoutCalculator {
    let rules: GameRules

    func payout(playerHand: Hand, dealerHand: Hand) -> (outcome: HandOutcome, amount: Double) {
        // Blackjack must be checked first — player blackjack pays bonus regardless of dealer bust.
        if playerHand.isBlackjack {
            if dealerHand.isBlackjack { return (.push, 0) }
            return (.blackjack, playerHand.bet * rules.blackjackPayout)
        }
        if playerHand.isBust { return (.lose, -playerHand.bet) }
        if dealerHand.isBust { return (.win, playerHand.bet) }
        if playerHand.total > dealerHand.total { return (.win, playerHand.bet) }
        if playerHand.total < dealerHand.total { return (.lose, -playerHand.bet) }
        return (.push, 0)
    }
}
