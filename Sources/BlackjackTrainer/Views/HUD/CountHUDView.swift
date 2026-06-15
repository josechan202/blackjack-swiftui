import SwiftUI

struct CountHUDView: View {
    let countingVM: CountingViewModel
    let heatVM: HeatViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("RC: \(countingVM.runningCount)")
                .font(.caption).bold().foregroundColor(.cyan)
            Text(String(format: "TC: %.1f", countingVM.trueCount))
                .font(.caption).foregroundColor(.green)
        }
        .padding(8)
        .background(.black.opacity(0.8))
        .cornerRadius(8)
    }
}
