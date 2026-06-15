import SwiftUI

// NOTE: @main is not used here because this is a library SPM target.
// In a real Xcode app target, this struct would have @main.
struct BlackjackApp: App {
    init() {
        // Sign in anonymously if Supabase is configured
        if let client = supabase {
            Task {
                if client.auth.currentSession == nil {
                    try? await client.auth.signInAnonymously()
                }
            }
        }
    }
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}
