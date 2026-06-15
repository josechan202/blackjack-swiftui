import Observation

@Observable
final class HeatViewModel {
    var state = HeatState()
    private var consecutiveHighBets = 0
    private var winStreak = 0

    func reportBet(minBet: Double, currentBet: Double) {
        let spread = currentBet / minBet
        var delta = 0

        if spread > 8 { delta += 40; state.events.append(.betSpreadHigh) }
        else if spread > 4 { delta += 20; state.events.append(.betSpreadLow) }

        if spread >= 3 {
            consecutiveHighBets += 1
            if consecutiveHighBets >= 3 { delta += 15; state.events.append(.consecutiveHighBets) }
        } else { consecutiveHighBets = 0 }

        state.level = min(100, state.level + delta)
    }

    func reportResult(won: Bool) {
        if won { winStreak += 1; if winStreak >= 5 { state.level = min(100, state.level + 10) } }
        else { winStreak = 0 }
    }

    func reset() { state = HeatState(); consecutiveHighBets = 0; winStreak = 0 }
}
