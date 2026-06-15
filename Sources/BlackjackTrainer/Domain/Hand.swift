import Foundation

/// Represents a hand of cards held by a player or dealer.
struct Hand: Sendable {
    private(set) var cards: [Card] = []

    /// Total value of the hand using optimal ace evaluation.
    var value: Int {
        var total = 0
        var aces = 0
        for card in cards where !card.isFaceDown {
            if card.rank == .ace {
                aces += 1
                total += 11
            } else {
                total += card.rank.value
            }
        }
        while total > 21 && aces > 0 {
            total -= 10
            aces -= 1
        }
        return total
    }

    /// Whether the hand is soft (contains an ace counted as 11).
    var isSoft: Bool {
        var total = 0
        var aces = 0
        for card in cards where !card.isFaceDown {
            if card.rank == .ace { aces += 1; total += 11 } else { total += card.rank.value }
        }
        return aces > 0 && total <= 21
    }

    var isBusted: Bool { value > 21 }
    var isBlackjack: Bool { cards.count == 2 && value == 21 }
    var isPair: Bool { cards.count == 2 && cards[0].rank == cards[1].rank }

    mutating func add(_ card: Card) {
        cards.append(card)
    }

    mutating func clear() {
        cards.removeAll()
    }
}
