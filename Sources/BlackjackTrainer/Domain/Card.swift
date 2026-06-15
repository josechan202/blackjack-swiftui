import Foundation

enum Rank: Int, CaseIterable, Identifiable {
    case two=2, three, four, five, six, seven, eight, nine, ten
    case jack, queen, king, ace

    var id: Int { rawValue }

    var value: Int {
        switch self {
        case .ace: return 11
        case .jack, .queen, .king: return 10
        default: return rawValue
        }
    }

    var displayName: String {
        switch self {
        case .jack: return "J"
        case .queen: return "Q"
        case .king: return "K"
        case .ace: return "A"
        default: return "\(rawValue)"
        }
    }
}

enum Suit: CaseIterable {
    case clubs, diamonds, hearts, spades
    var symbol: String {
        switch self {
        case .clubs: return "♣"
        case .diamonds: return "♦"
        case .hearts: return "♥"
        case .spades: return "♠"
        }
    }
    var isRed: Bool { self == .diamonds || self == .hearts }
}

struct Card: Identifiable, Equatable, Sendable {
    let id: UUID
    let rank: Rank
    let suit: Suit
    var isFaceDown: Bool

    init(rank: Rank, suit: Suit, isFaceDown: Bool = false) {
        self.id = UUID()
        self.rank = rank
        self.suit = suit
        self.isFaceDown = isFaceDown
    }

    var value: Int { rank.value }
}
