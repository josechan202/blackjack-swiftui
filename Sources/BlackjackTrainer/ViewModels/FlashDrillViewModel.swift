import Observation
import Foundation

@Observable
final class FlashDrillViewModel {
    let system: CountingSystem
    private(set) var currentCard: Card?
    private(set) var expectedTag: Int = 0
    private(set) var userAnswer: Int?
    private(set) var correct = 0
    private(set) var incorrect = 0
    private(set) var shown = 0
    private(set) var totalMs: Int = 0
    private(set) var isComplete = false
    let cardCount = 30

    private var cardShownAt: Date?

    init(system: CountingSystem) {
        self.system = system
        nextCard()
    }

    func nextCard() {
        if shown >= cardCount { isComplete = true; return }
        let rank = Rank.allCases.randomElement()!
        let suit = Suit.allCases.randomElement()!
        currentCard = Card(rank: rank, suit: suit)
        expectedTag = system.tagValue(for: rank)
        userAnswer = nil
        cardShownAt = Date()
    }

    func submitAnswer(_ answer: Int) {
        guard userAnswer == nil, let shownAt = cardShownAt else { return }
        let ms = Int(Date().timeIntervalSince(shownAt) * 1000)
        let isCorrect = answer == expectedTag
        userAnswer = answer
        correct += isCorrect ? 1 : 0
        incorrect += isCorrect ? 0 : 1
        totalMs += ms
        shown += 1
        Task { try? await Task.sleep(nanoseconds: 400_000_000); await MainActor.run { self.nextCard() } }
    }

    var accuracy: Double { (correct + incorrect) == 0 ? 0 : Double(correct) / Double(correct + incorrect) }
    var avgMs: Double { shown == 0 ? 0 : Double(totalMs) / Double(shown) }
}
