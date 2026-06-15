import Observation

@Observable
final class CountingViewModel {
    var engine: CountingEngine
    var overlayMode: OverlayMode = .beginner
    var isEnabled: Bool = false

    enum OverlayMode: String, CaseIterable { case off, beginner, intermediate, advanced }

    init(system: CountingSystem = .hiLo, deckCount: Int = 6) {
        self.engine = CountingEngine(system: system, deckCount: deckCount)
    }

    var runningCount: Int { engine.runningCount }
    var trueCount: Double { engine.trueCount }
    var decksRemaining: Double { engine.decksRemaining }
    var rankCounts: [Rank: Int] { engine.rankCounts }
    var estimatedEV: Double { engine.estimatedEV }

    func addCard(_ card: Card) { engine.addCard(card) }
    func reset() { engine.reset() }

    func changeSystem(_ system: CountingSystem) {
        engine = CountingEngine(system: system, deckCount: engine.deckCount)
    }
}
