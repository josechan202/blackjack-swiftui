import Foundation

struct DealerAI {
    let rules: GameRules

    func shouldHit(hand: Hand) -> Bool {
        if hand.total < 17 { return true }
        if hand.total == 17 && hand.isSoft && rules.dealerHitsOnSoft17 { return true }
        return false
    }
}
