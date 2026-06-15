import Foundation

struct CountingSystem: Identifiable, Hashable {
    let id: String
    let name: String
    let tags: [Rank: Int]
    let isBalanced: Bool
    let initialRunningCount: Int
    let isHalfStep: Bool

    func tagValue(for rank: Rank) -> Int { tags[rank] ?? 0 }

    static let hiLo = CountingSystem(id: "hi-lo", name: "Hi-Lo",
        tags: [.two:1,.three:1,.four:1,.five:1,.six:1,.seven:0,.eight:0,.nine:0,
               .ten:-1,.jack:-1,.queen:-1,.king:-1,.ace:-1],
        isBalanced: true, initialRunningCount: 0, isHalfStep: false)

    static let ko = { (deckCount: Int) in CountingSystem(id: "ko", name: "KO",
        tags: [.two:1,.three:1,.four:1,.five:1,.six:1,.seven:1,.eight:0,.nine:0,
               .ten:-1,.jack:-1,.queen:-1,.king:-1,.ace:-1],
        isBalanced: false, initialRunningCount: -4 * deckCount, isHalfStep: false)
    }

    static let hiOptI = CountingSystem(id: "hi-opt-i", name: "Hi-Opt I",
        tags: [.two:0,.three:1,.four:1,.five:1,.six:1,.seven:0,.eight:0,.nine:0,
               .ten:-1,.jack:-1,.queen:-1,.king:-1,.ace:0],
        isBalanced: true, initialRunningCount: 0, isHalfStep: false)

    static let hiOptII = CountingSystem(id: "hi-opt-ii", name: "Hi-Opt II",
        tags: [.two:1,.three:1,.four:2,.five:2,.six:1,.seven:1,.eight:0,.nine:0,
               .ten:-2,.jack:-2,.queen:-2,.king:-2,.ace:0],
        isBalanced: true, initialRunningCount: 0, isHalfStep: false)

    static let omegaII = CountingSystem(id: "omega-ii", name: "Omega II",
        tags: [.two:1,.three:1,.four:2,.five:2,.six:2,.seven:1,.eight:0,.nine:-1,
               .ten:-2,.jack:-2,.queen:-2,.king:-2,.ace:0],
        isBalanced: true, initialRunningCount: 0, isHalfStep: false)

    static let zenCount = CountingSystem(id: "zen", name: "Zen Count",
        tags: [.two:1,.three:1,.four:2,.five:2,.six:2,.seven:1,.eight:0,.nine:0,
               .ten:-2,.jack:-2,.queen:-2,.king:-2,.ace:-1],
        isBalanced: true, initialRunningCount: 0, isHalfStep: false)

    static let halves = CountingSystem(id: "halves", name: "Halves",
        tags: [.two:1,.three:2,.four:2,.five:3,.six:2,.seven:1,.eight:0,.nine:-1,
               .ten:-2,.jack:-2,.queen:-2,.king:-2,.ace:-2],
        isBalanced: true, initialRunningCount: 0, isHalfStep: true)

    static let reverePointCount = CountingSystem(id: "rpc", name: "Revere Point Count",
        tags: [.two:1,.three:2,.four:2,.five:3,.six:2,.seven:2,.eight:0,.nine:0,
               .ten:-2,.jack:-2,.queen:-2,.king:-2,.ace:-4],
        isBalanced: true, initialRunningCount: 0, isHalfStep: false)

    static let red7 = { (deckCount: Int) in CountingSystem(id: "red7", name: "Red 7",
        tags: [.two:1,.three:1,.four:1,.five:1,.six:1,.seven:1,.eight:0,.nine:0,
               .ten:-1,.jack:-1,.queen:-1,.king:-1,.ace:-1],
        isBalanced: false, initialRunningCount: -2 * deckCount, isHalfStep: false)
    }

    static let kissIII = { (deckCount: Int) in CountingSystem(id: "kiss-iii", name: "KISS III",
        tags: [.two:1,.three:1,.four:1,.five:1,.six:1,.seven:1,.eight:0,.nine:0,
               .ten:-1,.jack:-1,.queen:-1,.king:-1,.ace:0],
        isBalanced: false, initialRunningCount: -2 * deckCount, isHalfStep: false)
    }

    static let ustonAPC = CountingSystem(id: "uston-apc", name: "Uston APC",
        tags: [.two:1,.three:2,.four:2,.five:3,.six:2,.seven:2,.eight:1,.nine:-1,
               .ten:-3,.jack:-3,.queen:-3,.king:-3,.ace:0],
        isBalanced: true, initialRunningCount: 0, isHalfStep: false)

    static func allSystems(deckCount: Int) -> [CountingSystem] {
        [.hiLo, .ko(deckCount), .red7(deckCount), .kissIII(deckCount),
         .hiOptI, .zenCount, .halves, .reverePointCount, .hiOptII, .omegaII, .ustonAPC]
    }
}
