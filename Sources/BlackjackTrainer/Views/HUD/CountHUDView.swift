import SwiftUI

struct CountHUDView: View {
    let countingVM: CountingViewModel
    let heatVM: HeatViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(countingVM.engine.system.name)
                .font(.caption2).foregroundColor(.white.opacity(0.7))
            HStack {
                statBox("RC", "\(countingVM.runningCount)", .cyan)
                if countingVM.overlayMode != .off {
                    statBox("TC", String(format: "%.1f", countingVM.trueCount), .green)
                    statBox("Decks", String(format: "%.1f", countingVM.decksRemaining), .orange)
                }
            }
            if countingVM.overlayMode == .beginner {
                Text(String(format: "EV: %+.2f%%", countingVM.estimatedEV * 100))
                    .font(.caption).foregroundColor(countingVM.estimatedEV > 0 ? .green : .red)
                RankDistributionView(rankCounts: countingVM.rankCounts, deckCount: countingVM.engine.deckCount)
                HeatMeterView(heatVM: heatVM)
            }
        }
        .padding(10)
        .background(.black.opacity(0.8))
        .cornerRadius(10)
        .frame(maxWidth: 180)
    }

    private func statBox(_ label: String, _ value: String, _ color: Color) -> some View {
        VStack(spacing: 2) {
            Text(label).font(.caption2).foregroundColor(.gray)
            Text(value).font(.system(size: 18, weight: .bold)).foregroundColor(color)
        }
        .frame(minWidth: 44)
    }
}
