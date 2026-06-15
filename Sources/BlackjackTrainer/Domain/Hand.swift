import Foundation

struct Hand {
    private(set) var cards: [Card]
    var bet: Double = 0

    init(cards: [Card] = []) { self.cards = cards }

    var total: Int {
        var sum = cards.filter { !$0.isFaceDown }.map(\.rank.value).reduce(0, +)
        var aces = cards.filter { !$0.isFaceDown && $0.rank == .ace }.count
        while sum > 21 && aces > 0 { sum -= 10; aces -= 1 }
        return sum
    }

    var isSoft: Bool {
        // A hand is soft if it contains at least one visible ace that is being counted as 11.
        // That means: there are visible aces AND the total (after ace reduction) is <= 21,
        // which means at least one ace stayed at 11 rather than being reduced to 1.
        let visibleAces = cards.filter { !$0.isFaceDown && $0.rank == .ace }.count
        return visibleAces > 0 && total <= 21
    }

    var isBust: Bool { total > 21 }
    var isBlackjack: Bool { cards.count == 2 && total == 21 }
    var isPair: Bool { cards.count == 2 && cards[0].rank == cards[1].rank }

    mutating func add(_ card: Card) { cards.append(card) }

    mutating func revealCard(at index: Int) {
        guard cards.indices.contains(index) else { return }
        cards[index].isFaceDown = false
    }
}
