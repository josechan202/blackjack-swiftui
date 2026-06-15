import Observation
import Foundation

@Observable
final class RCSprintViewModel {
    var engine: CountingEngine
    private(set) var lastCard: Card?
    private(set) var pendingCheckpoint = false
    private(set) var userAnswer: Int?
    private(set) var correct = 0
    private(set) var incorrect = 0
    private(set) var shown = 0
    let total = 52

    init(system: CountingSystem) {
        engine = CountingEngine(system: system, deckCount: 1)
        dealNext()
    }

    func dealNext() {
        guard shown < total else { return }
        let card = Card(rank: Rank.allCases.randomElement()!, suit: Suit.allCases.randomElement()!)
        engine.addCard(card)
        lastCard = card
        shown += 1
        pendingCheckpoint = shown % 10 == 0
    }

    func submitCheckpoint(_ answer: Int) {
        let isCorrect = answer == engine.runningCount
        userAnswer = answer
        correct += isCorrect ? 1 : 0
        incorrect += isCorrect ? 0 : 1
        Task {
            try? await Task.sleep(nanoseconds: 600_000_000)
            await MainActor.run { self.pendingCheckpoint = false; self.userAnswer = nil; self.dealNext() }
        }
    }

    var isComplete: Bool { shown >= total && !pendingCheckpoint }
    var accuracy: Double { (correct + incorrect) == 0 ? 0 : Double(correct) / Double(correct + incorrect) }
}
