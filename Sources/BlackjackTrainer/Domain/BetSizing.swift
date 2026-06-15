import Foundation

struct BetSizing {
    static func recommended(trueCount: Double, minBet: Double) -> Double {
        switch trueCount {
        case 5...: return minBet * 8
        case 4...: return minBet * 6
        case 3...: return minBet * 4
        case 2...: return minBet * 2
        default:   return minBet
        }
    }
}
