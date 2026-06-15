import SwiftUI

// Note: @main is intentionally omitted here because BlackjackTrainer is a
// library target. In a real Xcode app target, this struct would be annotated
// with @main. Xcode generates the entry point via the App target's build
// settings (GENERATE_INFOPLIST_FILE + UIMainStoryboardFile removal).
struct BlackjackApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
