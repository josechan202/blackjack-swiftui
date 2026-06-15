import SwiftUI
struct SystemDetailView: View {
    let system: CountingSystem
    var body: some View {
        ScrollView {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 12) {
                ForEach(Rank.allCases, id: \.self) { rank in
                    let tag = system.tags[rank] ?? 0
                    VStack {
                        Text(rank.displayName).font(.headline)
                        Text(tag > 0 ? "+\(tag)" : "\(tag)")
                            .foregroundColor(tag > 0 ? .green : tag < 0 ? .red : .secondary)
                    }
                    .padding(8)
                    .background(Color.secondary.opacity(0.15))
                    .cornerRadius(8)
                }
            }
            .padding()
        }
        .navigationTitle(system.name)
    }
}
