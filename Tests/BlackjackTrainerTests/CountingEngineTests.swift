@testable import BlackjackTrainer
import Testing

@Test func hiLoSumsToZeroOverDeck() {
    let system = CountingSystem.hiLo
    let sum = Rank.allCases.map { system.tags[$0] ?? 0 }.reduce(0, +)
    #expect(sum == 0)
}
@Test func allBalancedSystemsSumToZero() {
    for system in CountingSystem.allSystems(deckCount: 6) where system.isBalanced {
        let sum = Rank.allCases.map { system.tags[$0] ?? 0 }.reduce(0, +)
        #expect(sum == 0, "\(system.name) should sum to 0")
    }
}
@Test func countingEngineTracksRC() {
    var engine = CountingEngine(system: .hiLo, deckCount: 6)
    let lowCard = Card(rank: .five, suit: .clubs)
    engine.addCard(lowCard)
    #expect(engine.runningCount == 1)
}
@Test func rankCountsDecrement() {
    var engine = CountingEngine(system: .hiLo, deckCount: 1)
    let ace = Card(rank: .ace, suit: .spades)
    engine.addCard(ace)
    #expect(engine.rankCounts[.ace] == 3)
}
