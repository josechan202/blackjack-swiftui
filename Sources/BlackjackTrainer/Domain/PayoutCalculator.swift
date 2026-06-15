import Foundation

enum HandOutcome { case win, lose, push, blackjack, surrender }

struct PayoutCalculator {
    let rules: GameRules

    func payout(playerHand: Hand, dealerHand: Hand) -> (outcome: HandOutcome, amount: Double) {
        if playerHand.isBust { return (.lose, -playerHand.bet) }
        if dealerHand.isBust { return (.win, playerHand.bet) }
        if playerHand.isBlackjack && !dealerHand.isBlackjack {
            return (.blackjack, playerHand.bet * rules.blackjackPayout)
        }
        if playerHand.total > dealerHand.total { return (.win, playerHand.bet) }
        if playerHand.total < dealerHand.total { return (.lose, -playerHand.bet) }
        return (.push, 0)
    }
}
