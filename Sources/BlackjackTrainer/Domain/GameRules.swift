import Foundation

struct GameRules {
    var deckCount: Int = 6
    var penetration: Double = 0.75
    var dealerHitsOnSoft17: Bool = true
    var blackjackPayout: Double = 1.5  // 3:2 = 1.5, 6:5 = 1.2
    var doubleAfterSplit: Bool = true
    var resplitAces: Bool = false
    var surrenderAllowed: Bool = true
    var minBet: Double = 10
    var maxBet: Double = 500
    var playerCount: Int = 1  // 1-7 other players

    static let standard = GameRules()
    static let houseFriendly = GameRules(dealerHitsOnSoft17: true, blackjackPayout: 1.2, surrenderAllowed: false)
    static let playerFriendly = GameRules(dealerHitsOnSoft17: false, blackjackPayout: 1.5, surrenderAllowed: true)
}

/// Player action options.
enum PlayerAction: String, CaseIterable, Sendable {
    case hit = "Hit"
    case stand = "Stand"
    case double = "Double"
    case split = "Split"
    case surrender = "Surrender"
}
