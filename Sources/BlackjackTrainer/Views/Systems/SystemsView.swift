import SwiftUI
struct SystemsView: View {
    var body: some View {
        List(CountingSystem.allSystems(deckCount: 6)) { system in
            NavigationLink(destination: SystemDetailView(system: system)) {
                VStack(alignment: .leading) {
                    Text(system.name).font(.headline)
                    Text(system.isBalanced ? "Balanced" : "Unbalanced")
                        .font(.caption).foregroundColor(.secondary)
                }
            }
        }
        .navigationTitle("Counting Systems")
    }
}
