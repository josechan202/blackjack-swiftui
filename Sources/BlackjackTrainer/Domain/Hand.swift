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
        // A hand is soft if it contains a visible ace counted as 11 (total would still be <= 21 with ace as 11)
        let visibleAces = cards.filter { !$0.isFaceDown && $0.rank == .ace }.count
        guard visibleAces > 0 else { return false }
        let hardSum = cards.filter { !$0.isFaceDown }.map(\.rank.value).reduce(0, +)
        // hardSum uses ace as 11 each time; if hardSum <= 21, at least one ace is counting as 11
        return hardSum <= 21
    }

    var isBust: Bool { total > 21 }
    var isBlackjack: Bool { cards.count == 2 && total == 21 }
    var isPair: Bool { cards.count == 2 && cards[0].rank == cards[1].rank }

    mutating func add(_ card: Card) { cards.append(card) }
}
