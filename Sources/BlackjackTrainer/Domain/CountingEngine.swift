import Foundation

struct CountingEngine {
    let system: CountingSystem
    let deckCount: Int
    private(set) var runningCount: Int
    private(set) var cardsDealt: Int = 0
    private(set) var rankCounts: [Rank: Int]

    init(system: CountingSystem, deckCount: Int) {
        self.system = system
        self.deckCount = deckCount
        self.runningCount = system.initialRunningCount
        self.rankCounts = Dictionary(uniqueKeysWithValues: Rank.allCases.map { ($0, deckCount * 4) })
    }

    var cardsRemaining: Int { deckCount * 52 - cardsDealt }
    var decksRemaining: Double { max(Double(cardsRemaining) / 52.0, 0.5) }
    var penetration: Double { Double(cardsDealt) / Double(deckCount * 52) }

    var trueCount: Double {
        guard system.isBalanced else { return Double(runningCount) }
        let raw = Double(runningCount) / decksRemaining
        return system.isHalfStep ? (raw / 2.0) : raw
    }

    var trueCountRounded: Int { Int(trueCount.rounded()) }
    var trueCountHalfRounded: Double { (trueCount * 2).rounded() / 2 }

    mutating func addCard(_ card: Card) {
        guard !card.isFaceDown else { return }
        runningCount += system.tagValue(for: card.rank)
        cardsDealt += 1
        rankCounts[card.rank, default: 0] -= 1
    }

    mutating func reset() {
        runningCount = system.initialRunningCount
        cardsDealt = 0
        rankCounts = Dictionary(uniqueKeysWithValues: Rank.allCases.map { ($0, deckCount * 4) })
    }

    var estimatedEV: Double { (trueCount - 1) * 0.005 }
}
