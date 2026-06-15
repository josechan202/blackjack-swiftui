import SwiftUI

struct ExamView: View {
    @State private var vm = ExamViewModel(system: .hiLo)

    var body: some View {
        VStack(spacing: 24) {
            if vm.isComplete {
                Text("Exam Complete!").font(.largeTitle).bold()
                if let tier = vm.certTier {
                    Text("\(tier) Certification!").font(.title).foregroundColor(tierColor(tier))
                } else {
                    Text("Keep practicing").foregroundColor(.secondary)
                }
                Text(String(format: "Score: %.0f%%", vm.accuracy * 100)).font(.title2)
                Button("Try Again") { vm = ExamViewModel(system: vm.system) }
                    .buttonStyle(.borderedProminent)
            } else if vm.currentIndex < vm.tasks.count {
                let task = vm.tasks[vm.currentIndex]
                Text(task.prompt).font(.title2).bold()
                Text("\(vm.currentIndex + 1) / \(vm.tasks.count)").foregroundColor(.secondary)
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 12) {
                    ForEach([-6,-5,-4,-3,-2,-1,0,1,2,3,4,5,6].map { Double($0) }, id: \.self) { val in
                        Button(val >= 0 ? "+\(Int(val))" : "\(Int(val))") { vm.submit(val) }
                            .buttonStyle(.borderedProminent).tint(.blue)
                    }
                }
                .padding(.horizontal)
            }
        }
        .padding()
        .navigationTitle("Exam Mode")
    }

    private func tierColor(_ tier: String) -> Color {
        switch tier {
        case "Gold": return .yellow
        case "Silver": return .gray
        case "Bronze": return .orange
        default: return .primary
        }
    }
}
