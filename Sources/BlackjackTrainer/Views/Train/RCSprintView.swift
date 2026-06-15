import SwiftUI

struct RCSprintView: View {
    @State private var vm = RCSprintViewModel(system: .hiLo)

    var body: some View {
        VStack(spacing: 24) {
            if vm.isComplete {
                Text("Sprint Complete!").font(.largeTitle).bold()
                Text(String(format: "Accuracy: %.1f%%", vm.accuracy * 100)).font(.title2)
                Button("Try Again") { vm = RCSprintViewModel(system: vm.engine.system) }
                    .buttonStyle(.borderedProminent)
            } else if vm.pendingCheckpoint {
                Text("Running Count?").font(.title2).bold()
                Text("Cards dealt: \(vm.shown)").foregroundColor(.secondary)
                NumpadView { vm.submitCheckpoint($0) }
            } else {
                if let card = vm.lastCard {
                    CardView(card: card, width: 100, height: 150)
                }
                Text("\(vm.shown)/\(vm.total)").foregroundColor(.secondary)
                Button("Next Card") { vm.dealNext() }
                    .buttonStyle(.borderedProminent)
                    .disabled(vm.pendingCheckpoint)
            }
        }
        .padding()
        .navigationTitle("RC Sprint")
    }
}
