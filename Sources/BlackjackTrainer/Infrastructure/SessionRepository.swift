import Supabase
import Foundation

struct SessionRepository {
    private let client: SupabaseClient?

    init(client: SupabaseClient? = supabase) {
        self.client = client
    }

    func saveDrillResult(drillType: String, systemName: String, accuracy: Double, avgMs: Double?) async {
        guard let client else { return }
        // currentSession is synchronous and non-throwing
        guard let userId = client.auth.currentSession?.user.id else { return }
        let values: [String: String] = [
            "user_id": userId.uuidString,
            "drill_type": drillType,
            "system_name": systemName,
            "accuracy": String(accuracy),
            "avg_ms": avgMs.map { String($0) } ?? "",
        ]
        try? await client.from("drill_results").insert(values).execute()
    }

    func saveCertification(systemName: String, tier: String) async {
        guard let client else { return }
        guard let userId = client.auth.currentSession?.user.id else { return }
        let values: [String: String] = [
            "user_id": userId.uuidString,
            "system_name": systemName,
            "tier": tier,
            "earned_at": ISO8601DateFormatter().string(from: Date()),
        ]
        try? await client.from("certifications").upsert(values).execute()
    }
}
