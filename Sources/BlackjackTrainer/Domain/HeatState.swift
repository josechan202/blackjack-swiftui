import Foundation

/// Casino heat level — how much the dealer/pit suspects card counting.
enum HeatLevel: Int, CaseIterable, Comparable, Sendable {
    case none = 0
    case mild = 1
    case moderate = 2
    case hot = 3
    case critical = 4

    static func < (lhs: HeatLevel, rhs: HeatLevel) -> Bool {
        lhs.rawValue < rhs.rawValue
    }

    var label: String {
        switch self {
        case .none:     return "None"
        case .mild:     return "Mild"
        case .moderate: return "Moderate"
        case .hot:      return "Hot"
        case .critical: return "Critical"
        }
    }
}

/// Tracks and computes the current heat level based on player behaviour.
// TODO: Task 5 will revise this per the plan. Sendable marking is intentionally temporary.
@Observable
final class HeatState: @unchecked Sendable {
    private(set) var level: HeatLevel = .none
    private(set) var score: Double = 0.0

    /// Increment heat by `delta` and recompute level.
    func increase(by delta: Double) {
        score = min(score + delta, 100.0)
        updateLevel()
    }

    /// Decay heat over time.
    func decay(by delta: Double) {
        score = max(score - delta, 0.0)
        updateLevel()
    }

    func reset() {
        score = 0
        level = .none
    }

    private func updateLevel() {
        switch score {
        case 0 ..< 20:  level = .none
        case 20 ..< 40: level = .mild
        case 40 ..< 65: level = .moderate
        case 65 ..< 85: level = .hot
        default:         level = .critical
        }
    }
}
