import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            NavigationStack { GameView() }
                .tabItem { Label("Play", systemImage: "suit.spade.fill") }
            NavigationStack { AutoplayView() }
                .tabItem { Label("AI Play", systemImage: "cpu") }
            NavigationStack { TrainView() }
                .tabItem { Label("Train", systemImage: "graduationcap") }
            NavigationStack { SystemsView() }
                .tabItem { Label("Systems", systemImage: "list.number") }
            NavigationStack { StatsView() }
                .tabItem { Label("Stats", systemImage: "chart.bar") }
        }
    }
}
