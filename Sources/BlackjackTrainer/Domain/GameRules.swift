import Foundation

/// Encodes the rule-set for a specific table.
struct GameRules: Sendable {
    /// Number of decks in the shoe.
    var numberOfDecks: Int = 6

    /// Dealer hits on soft 17.
    var dealerHitsSoft17: Bool = true

    /// Player may double after split.
    var doubleAfterSplit: Bool = true

    /// Player may re-split aces.
    var resplitAces: Bool = false

    /// Blackjack pays 3:2 when true; 6:5 when false.
    var blackjackPays3to2: Bool = true

    /// Late surrender allowed.
    var lateSurrender: Bool = true

    /// Deck penetration fraction before reshuffle (0.0–1.0).
    var reshufflePenetration: Double = 0.75

    static let standard = GameRules()
}

/// Player action options.
enum PlayerAction: String, CaseIterable, Sendable {
    case hit = "Hit"
    case stand = "Stand"
    case double = "Double"
    case split = "Split"
    case surrender = "Surrender"
}
