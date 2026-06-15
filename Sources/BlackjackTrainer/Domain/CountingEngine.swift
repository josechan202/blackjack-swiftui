import Foundation

/// Maintains running count, true count, and deck composition.
// TODO: Task 4 will replace this with a struct (value type) per the plan.
// The @unchecked Sendable is intentionally temporary — this class will be replaced.
@Observable
final class CountingEngine: @unchecked Sendable {
    private(set) var runningCount: Int = 0
    private(set) var cardsDealt: Int = 0

    var system: CountingSystem
    var numberOfDecks: Int

    init(system: CountingSystem = .hiLo, numberOfDecks: Int = 6) {
        self.system = system
        self.numberOfDecks = numberOfDecks
    }

    /// Decks remaining in the shoe (estimated).
    var decksRemaining: Double {
        let cardsRemaining = max(1, numberOfDecks * 52 - cardsDealt)
        return Double(cardsRemaining) / 52.0
    }

    /// True count = running count / decks remaining.
    var trueCount: Double {
        guard decksRemaining > 0 else { return 0 }
        return Double(runningCount) / decksRemaining
    }

    /// True count rounded to nearest integer.
    var trueCountRounded: Int { Int(trueCount.rounded()) }

    /// Process a dealt card and update the running count.
    func process(_ card: Card) {
        guard !card.isFaceDown else { return }
        runningCount += system.tag(for: card)
        cardsDealt += 1
    }

    /// Reset after a reshuffle.
    func reset() {
        runningCount = 0
        cardsDealt = 0
    }
}
