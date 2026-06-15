import Supabase
import Foundation

enum SupabaseConfig {
    static let urlString = ProcessInfo.processInfo.environment["SUPABASE_URL"] ?? ""
    static let anonKey = ProcessInfo.processInfo.environment["SUPABASE_ANON_KEY"] ?? ""
}

// Lazy initialization — only created when env vars are present
func makeSupabaseClient() -> SupabaseClient? {
    guard let url = URL(string: SupabaseConfig.urlString), !SupabaseConfig.urlString.isEmpty,
          !SupabaseConfig.anonKey.isEmpty else { return nil }
    return SupabaseClient(supabaseURL: url, supabaseKey: SupabaseConfig.anonKey)
}

// Shared instance — nil when env vars not set (e.g., in tests or dev without credentials)
let supabase: SupabaseClient? = makeSupabaseClient()
