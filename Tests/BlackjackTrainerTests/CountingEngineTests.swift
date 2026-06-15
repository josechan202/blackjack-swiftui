import Testing
@testable import BlackjackTrainer

@Test func countingEngineTracksRunningCount() {
    let engine = CountingEngine(system: .hiLo, numberOfDecks: 6)
    let lowCard = Card(rank: .five, suit: .hearts)   // Hi-Lo tag: +1
    let highCard = Card(rank: .king, suit: .spades)  // Hi-Lo tag: -1

    engine.process(lowCard)
    #expect(engine.runningCount == 1)

    engine.process(highCard)
    #expect(engine.runningCount == 0)
}

@Test func trueCountDividesByDecksRemaining() {
    let engine = CountingEngine(system: .hiLo, numberOfDecks: 6)
    // Process 6 low cards → RC = +6; ~6 decks remain → TC ≈ +1
    for _ in 0..<6 {
        engine.process(Card(rank: .two, suit: .clubs))
    }
    #expect(engine.runningCount == 6)
    #expect(engine.trueCount > 0)
}
