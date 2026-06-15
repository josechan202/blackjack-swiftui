import Foundation

/// A shoe of one or more standard 52-card decks.
struct Deck: Sendable {
    private(set) var cards: [Card]

    /// Number of decks in this shoe.
    let numberOfDecks: Int

    init(numberOfDecks: Int = 6) {
        self.numberOfDecks = numberOfDecks
        self.cards = Deck.buildShoe(numberOfDecks: numberOfDecks)
    }

    /// Total cards originally in the shoe.
    var totalCards: Int { numberOfDecks * 52 }

    /// Cards remaining in the shoe.
    var remaining: Int { cards.count }

    /// Penetration as a fraction (0.0 = full shoe, 1.0 = all cards dealt).
    var penetration: Double {
        guard totalCards > 0 else { return 0 }
        return Double(totalCards - remaining) / Double(totalCards)
    }

    /// Draw the top card from the shoe.
    mutating func draw() -> Card? {
        guard !cards.isEmpty else { return nil }
        return cards.removeFirst()
    }

    /// Shuffle the shoe.
    mutating func shuffle() {
        cards.shuffle()
    }

    /// Rebuild and shuffle the shoe.
    mutating func reset() {
        cards = Deck.buildShoe(numberOfDecks: numberOfDecks)
        shuffle()
    }

    private static func buildShoe(numberOfDecks: Int) -> [Card] {
        var shoe: [Card] = []
        for _ in 0 ..< numberOfDecks {
            for suit in Suit.allCases {
                for rank in Rank.allCases {
                    shoe.append(Card(rank: rank, suit: suit))
                }
            }
        }
        return shoe
    }
}
