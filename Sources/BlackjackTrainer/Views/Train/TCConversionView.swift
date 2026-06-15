import SwiftUI

struct TCConversionView: View {
    @State private var vm = TCConversionViewModel()

    var body: some View {
        VStack(spacing: 24) {
            if vm.isComplete {
                Text("Done!").font(.largeTitle).bold()
                Text(String(format: "Accuracy: %.1f%%", vm.accuracy * 100)).font(.title2)
                Button("Try Again") { vm = TCConversionViewModel() }
                    .buttonStyle(.borderedProminent)
            } else {
                Text("RC = \(vm.runningCount)").font(.title).bold()
                Text(String(format: "Decks remaining: %.0f", vm.decks)).foregroundColor(.secondary)
                Text("What is the True Count?").font(.headline)
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 12) {
                    ForEach([-6,-5,-4,-3,-2,-1,0,1,2,3,4,5,6].map { Double($0) }, id: \.self) { val in
                        Button(val >= 0 ? "+\(Int(val))" : "\(Int(val))") { vm.submitAnswer(val) }
                            .buttonStyle(.borderedProminent)
                            .tint(answerColor(val))
                            .disabled(vm.userAnswer != nil)
                    }
                }
                .padding(.horizontal)
                Text("\(vm.shown)/\(vm.total)").foregroundColor(.secondary)
            }
        }
        .padding()
        .navigationTitle("TC Conversion")
    }

    private func answerColor(_ val: Double) -> Color {
        guard let answer = vm.userAnswer else { return .blue }
        if val == answer { return abs(answer - vm.expectedTC) <= 0.5 ? .green : .red }
        return .secondary
    }
}
