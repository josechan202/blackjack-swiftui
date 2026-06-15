import Foundation

/// Calculates payouts for various hand outcomes.
struct PayoutCalculator: Sendable {
    let rules: GameRules

    init(rules: GameRules = .standard) {
        self.rules = rules
    }

    enum Outcome: Sendable {
        case blackjack
        case win
        case push
        case loss
        case surrender
    }

    /// Net profit/loss for a given bet and outcome.
    func payout(bet: Double, outcome: Outcome) -> Double {
        switch outcome {
        case .blackjack:
            return rules.blackjackPays3to2 ? bet * 1.5 : bet * 1.2
        case .win:
            return bet
        case .push:
            return 0
        case .loss:
            return -bet
        case .surrender:
            return -bet / 2
        }
    }
}
