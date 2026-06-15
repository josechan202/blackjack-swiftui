import Observation
import Foundation

@Observable
final class TCConversionViewModel {
    private(set) var runningCount: Int = 0
    private(set) var decks: Double = 1.0
    private(set) var expectedTC: Double = 0
    private(set) var userAnswer: Double?
    private(set) var correct = 0
    private(set) var incorrect = 0
    private(set) var shown = 0
    let total = 20

    init() { nextQuestion() }

    func nextQuestion() {
        if shown >= total { return }
        runningCount = Int.random(in: -10...10)
        decks = [1.0, 2.0, 3.0, 4.0, 5.0].randomElement()!
        // Round to nearest integer — UI presents integer buttons only
        expectedTC = (Double(runningCount) / decks).rounded()
        userAnswer = nil
    }

    func submitAnswer(_ answer: Double) {
        guard userAnswer == nil else { return }
        let isCorrect = abs(answer - expectedTC) <= 0.5
        userAnswer = answer
        correct += isCorrect ? 1 : 0
        incorrect += isCorrect ? 0 : 1
        shown += 1
        Task {
            try? await Task.sleep(nanoseconds: 600_000_000)
            await MainActor.run { self.nextQuestion() }
        }
    }

    var isComplete: Bool { shown >= total }
    var accuracy: Double { shown == 0 ? 0 : Double(correct) / Double(shown) }
}
