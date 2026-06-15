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
        // A hand is soft if at least one visible ace is still counted as 11.
        // Compare total (with optimal ace reduction) against hard total (all aces = 1).
        // If total > hardTotal, at least one ace is contributing 11 instead of 1.
        let visibleCards = cards.filter { !$0.isFaceDown }
        guard visibleCards.contains(where: { $0.rank == .ace }) else { return false }
        let hardTotal = visibleCards.map { $0.rank == .ace ? 1 : $0.rank.value }.reduce(0, +)
        return total > hardTotal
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
