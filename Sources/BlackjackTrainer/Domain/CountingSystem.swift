import Foundation

/// A card counting system definition.
struct CountingSystem: Identifiable, Sendable {
    let id: UUID
    let name: String
    /// Tag values keyed by Rank.
    let tagValues: [Rank: Int]

    init(id: UUID = UUID(), name: String, tagValues: [Rank: Int]) {
        self.id = id
        self.name = name
        self.tagValues = tagValues
    }

    /// Tag value for the given card.
    func tag(for card: Card) -> Int {
        tagValues[card.rank] ?? 0
    }

    // MARK: - Built-in systems

    /// Hi-Lo: the most widely taught balanced system.
    static let hiLo = CountingSystem(
        name: "Hi-Lo",
        tagValues: [
            .two: +1, .three: +1, .four: +1, .five: +1, .six: +1,
            .seven: 0, .eight: 0, .nine: 0,
            .ten: -1, .jack: -1, .queen: -1, .king: -1, .ace: -1
        ]
    )

    /// KO (Knockout): unbalanced system, no true-count conversion needed.
    static let ko = CountingSystem(
        name: "KO",
        tagValues: [
            .two: +1, .three: +1, .four: +1, .five: +1, .six: +1, .seven: +1,
            .eight: 0, .nine: 0,
            .ten: -1, .jack: -1, .queen: -1, .king: -1, .ace: -1
        ]
    )

    /// Hi-Opt II: balanced level-2 system.
    static let hiOpt2 = CountingSystem(
        name: "Hi-Opt II",
        tagValues: [
            .two: +1, .three: +1, .four: +2, .five: +2, .six: +1, .seven: +1,
            .eight: 0, .nine: 0,
            .ten: -2, .jack: -2, .queen: -2, .king: -2, .ace: 0
        ]
    )

    static let allSystems: [CountingSystem] = [.hiLo, .ko, .hiOpt2]
}
