import SwiftUI

struct BettingView: View {
    let minBet: Double
    let maxBet: Double
    let onBet: (Double) -> Void

    var body: some View {
        HStack(spacing: 12) {
            ForEach([10.0, 25.0, 50.0, 100.0], id: \.self) { amount in
                Button("$\(Int(amount))") { onBet(amount) }
                    .buttonStyle(.borderedProminent).tint(.orange)
            }
        }
    }
}
