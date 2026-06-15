import Foundation

struct HeatState {
    var level: Int = 0
    var events: [HeatEvent] = []

    var pitBossWatching: Bool { level >= 60 }
    var shuffleUpForced: Bool { level >= 80 }
    var backedOff: Bool { level >= 100 }
}

enum HeatEvent { case betSpreadLow, betSpreadHigh, winStreak, consecutiveHighBets }
