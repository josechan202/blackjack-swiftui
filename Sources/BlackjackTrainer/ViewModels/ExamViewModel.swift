import Observation
import Foundation

@Observable
final class ExamViewModel {
    struct ExamTask { let prompt: String; let expected: Double }
    private(set) var tasks: [ExamTask] = []
    private(set) var currentIndex = 0
    private(set) var correct = 0
    private(set) var totalMs = 0
    private(set) var isComplete = false
    private var taskStarted = Date()
    let system: CountingSystem

    init(system: CountingSystem) {
        self.system = system
        generateTasks()
    }

    private func generateTasks() {
        tasks = (0..<20).map { _ in
            let rc = Int.random(in: -10...10)
            let decks = [1.0, 2.0, 3.0, 4.0, 5.0].randomElement()!
            let tc = (Double(rc) / decks * 2).rounded() / 2
            return ExamTask(prompt: "RC=\(rc), Decks=\(Int(decks)) → TC?", expected: tc)
        }
        taskStarted = Date()
    }

    func submit(_ answer: Double) {
        guard currentIndex < tasks.count else { return }
        let ms = Int(Date().timeIntervalSince(taskStarted) * 1000)
        let task = tasks[currentIndex]
        correct += abs(answer - task.expected) <= 0.5 ? 1 : 0
        totalMs += ms
        currentIndex += 1
        if currentIndex >= tasks.count {
            isComplete = true
            // Save results to Supabase if configured
            if let tier = certTier {
                let systemName = system.name
                let acc = accuracy
                let avgMs = tasks.isEmpty ? 0.0 : Double(totalMs) / Double(tasks.count)
                Task {
                    await SessionRepository().saveCertification(systemName: systemName, tier: tier)
                    await SessionRepository().saveDrillResult(drillType: "exam", systemName: systemName,
                        accuracy: acc, avgMs: avgMs)
                }
            }
        } else { taskStarted = Date() }
    }

    var accuracy: Double { tasks.isEmpty ? 0 : Double(correct) / Double(tasks.count) }
    var certTier: String? {
        guard isComplete else { return nil }
        let avgMs = tasks.isEmpty ? 0.0 : Double(totalMs) / Double(tasks.count)
        if accuracy >= 0.95 && avgMs < 3000 { return "Gold" }
        if accuracy >= 0.90 { return "Silver" }
        if accuracy >= 0.80 { return "Bronze" }
        return nil
    }
}
