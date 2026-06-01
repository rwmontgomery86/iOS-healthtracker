import Foundation
import Supabase

@MainActor
protocol DailyCheckInRepository {
    func checkIn(on date: String, userID: String) async throws -> DailyCheckIn?
    func upsert(_ checkIn: DailyCheckIn, userID: String) async throws -> DailyCheckIn
}

final class SupabaseDailyCheckInRepository: DailyCheckInRepository {
    private let client: SupabaseClient
    private let table = "daily_check_ins"

    init(client: SupabaseClient) {
        self.client = client
    }

    func checkIn(on date: String, userID: String) async throws -> DailyCheckIn? {
        let rows: [DailyCheckInRow] = try await client
            .from(table)
            .select()
            .eq("user_id", value: userID)
            .eq("date", value: date)
            .limit(1)
            .execute()
            .value
        return rows.first?.checkIn
    }

    func upsert(_ checkIn: DailyCheckIn, userID: String) async throws -> DailyCheckIn {
        let row = DailyCheckInRow(checkIn: checkIn, userID: userID)
        try await client
            .from(table)
            .upsert(row)
            .execute()
        return checkIn
    }
}
