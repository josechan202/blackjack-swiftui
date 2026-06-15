import Foundation

struct Shoe {
    private(set) var cards: [Card]
    let deckCount: Int

    init(deckCount: Int) {
        self.deckCount = deckCount
        self.cards = Self.build(deckCount: deckCount)
    }

    private static func build(deckCount: Int) -> [Card] {
        var deck: [Card] = []
        for _ in 0..<deckCount {
            for suit in Suit.allCases {
                for rank in Rank.allCases {
                    deck.append(Card(rank: rank, suit: suit))
                }
            }
        }
        return deck
    }

    mutating func shuffle() {
        cards.shuffle()
    }

    mutating func deal() -> Card? {
        guard !cards.isEmpty else { return nil }
        return cards.removeFirst()
    }

    var penetration: Double {
        let total = Double(deckCount * 52)
        let dealt = total - Double(cards.count)
        return dealt / total
    }

    /// Rebuild and shuffle the shoe (e.g. after penetration threshold reached).
    mutating func reset() {
        cards = Self.build(deckCount: deckCount)
        shuffle()
    }
}
