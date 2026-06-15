import SwiftUI

struct HeatMeterView: View {
    let heatVM: HeatViewModel
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack {
                Image(systemName: "eye").font(.caption2)
                Text("Heat: \(heatVM.state.level)").font(.caption2)
            }.foregroundColor(heatColor)
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 2).fill(Color.white.opacity(0.2))
                    RoundedRectangle(cornerRadius: 2).fill(heatColor)
                        .frame(width: geo.size.width * Double(heatVM.state.level) / 100)
                }
            }.frame(height: 6)
            if heatVM.state.pitBossWatching {
                Text("Pit boss watching").font(.system(size: 8)).foregroundColor(.orange)
            }
        }
    }
    private var heatColor: Color {
        heatVM.state.level < 50 ? .green : heatVM.state.level < 80 ? .orange : .red
    }
}
