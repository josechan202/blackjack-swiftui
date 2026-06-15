import Foundation

/// Represents a playing card suit.
enum Suit: String, CaseIterable, Sendable {
    case clubs = "♣"
    case diamonds = "♦"
    case hearts = "♥"
    case spades = "♠"
}

/// Represents a playing card rank.
enum Rank: CaseIterable, Sendable, Equatable {
    case two, three, four, five, six, seven, eight, nine, ten
    case jack, queen, king, ace

    /// The blackjack value of this rank (high ace = 11).
    var value: Int {
        switch self {
        case .two:   return 2
        case .three: return 3
        case .four:  return 4
        case .five:  return 5
        case .six:   return 6
        case .seven: return 7
        case .eight: return 8
        case .nine:  return 9
        case .ten, .jack, .queen, .king: return 10
        case .ace:   return 11
        }
    }

    var symbol: String {
        switch self {
        case .two:   return "2"
        case .three: return "3"
        case .four:  return "4"
        case .five:  return "5"
        case .six:   return "6"
        case .seven: return "7"
        case .eight: return "8"
        case .nine:  return "9"
        case .ten:   return "10"
        case .jack:  return "J"
        case .queen: return "Q"
        case .king:  return "K"
        case .ace:   return "A"
        }
    }
}

/// A single playing card.
struct Card: Identifiable, Sendable {
    let id: UUID
    let rank: Rank
    let suit: Suit
    var isFaceUp: Bool

    init(rank: Rank, suit: Suit, isFaceUp: Bool = true) {
        self.id = UUID()
        self.rank = rank
        self.suit = suit
        self.isFaceUp = isFaceUp
    }

    var description: String { "\(rank.symbol)\(suit.rawValue)" }
}
