import Foundation

/// Dealer AI that plays by casino rules.
struct DealerAI: Sendable {
    let rules: GameRules

    init(rules: GameRules = .standard) {
        self.rules = rules
    }

    /// Returns true if the dealer must hit the current hand.
    func shouldHit(hand: Hand) -> Bool {
        let value = hand.value
        if value < 17 { return true }
        if value == 17 && hand.isSoft && rules.dealerHitsSoft17 { return true }
        return false
    }
}
