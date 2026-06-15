import SwiftUI

struct FlashDrillView: View {
    @State private var vm = FlashDrillViewModel(system: .hiLo)

    var body: some View {
        if vm.isComplete {
            VStack(spacing: 20) {
                Text("Done!").font(.largeTitle).bold()
                Text(String(format: "Accuracy: %.1f%%", vm.accuracy * 100)).font(.title2)
                Text(String(format: "Avg: %.0fms", vm.avgMs)).foregroundColor(.secondary)
                Button("Try Again") { vm = FlashDrillViewModel(system: vm.system) }
                    .buttonStyle(.borderedProminent)
            }
        } else {
            VStack(spacing: 32) {
                if let card = vm.currentCard {
                    CardView(card: card, width: 120, height: 180)
                        .animation(.spring(), value: card.id)
                }
                Text("\(vm.shown)/\(vm.cardCount)").foregroundColor(.secondary)
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 12) {
                    ForEach([-3,-2,-1,0,1,2,3], id: \.self) { val in
                        Button(val >= 0 ? "+\(val)" : "\(val)") { vm.submitAnswer(val) }
                            .buttonStyle(.borderedProminent)
                            .tint(answerColor(val))
                            .disabled(vm.userAnswer != nil)
                    }
                }
                .padding(.horizontal)
                HStack {
                    Text("✓ \(vm.correct)").foregroundColor(.green)
                    Text("✗ \(vm.incorrect)").foregroundColor(.red)
                }
            }
            .padding()
            .navigationTitle("Flash Drill")
        }
    }

    private func answerColor(_ val: Int) -> Color {
        guard let answer = vm.userAnswer else { return .blue }
        if val == answer { return val == vm.expectedTag ? .green : .red }
        return .secondary
    }
}
