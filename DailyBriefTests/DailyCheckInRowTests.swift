import XCTest
@testable import DailyBrief

final class DailyCheckInRowTests: XCTestCase {
    func testRowEncodingUsesSupabaseSnakeCaseContract() throws {
        let row = DailyCheckInRow(checkIn: sampleCheckIn(), userID: "user-1")
        let data = try JSONEncoder().encode(row)
        let object = try XCTUnwrap(JSONSerialization.jsonObject(with: data) as? [String: Any])

        XCTAssertEqual(object["user_id"] as? String, "user-1")
        XCTAssertEqual(object["mental_clarity_score"] as? Int, 8)
        XCTAssertEqual(object["hard_crash_5pm"] as? Bool, true)
        XCTAssertEqual(object["strength_type"] as? String, "Upper body")
        XCTAssertEqual(object["aerobic_intensity"] as? String, "Zone 2")
        XCTAssertEqual(object["mobility_focus_area"] as? String, "Hips")
        XCTAssertEqual(object["protein_at_lunch"] as? Bool, true)
        XCTAssertEqual(object["caffeine_after_2pm"] as? Bool, true)
        XCTAssertNil(object["unused_key"])
    }

    func testRowRoundTripsOptionalEnumAndDurationFields() {
        let checkIn = sampleCheckIn()
        let row = DailyCheckInRow(checkIn: checkIn, userID: "user-1")
        let mapped = row.checkIn

        XCTAssertEqual(mapped.id, checkIn.id)
        XCTAssertEqual(mapped.strengthType, .upperBody)
        XCTAssertEqual(mapped.strengthDurationMin, 42)
        XCTAssertEqual(mapped.aerobicType, .bike)
        XCTAssertEqual(mapped.aerobicIntensity, .zone2)
        XCTAssertEqual(mapped.mobilityFocusArea, .hips)
        XCTAssertEqual(mapped.mobilityDurationMin, 12)
        XCTAssertEqual(mapped.notes, "Heavy meeting day.")
    }

    private func sampleCheckIn() -> DailyCheckIn {
        DailyCheckIn(
            id: "check-1",
            date: "2026-05-31",
            energyScore: 7,
            mentalClarityScore: 8,
            sleepQualityScore: 6,
            stressControlScore: 5,
            mobilityScore: 7,
            hardCrash5pm: true,
            notes: "Heavy meeting day.",
            strengthCompleted: true,
            strengthType: .upperBody,
            strengthDurationMin: 42,
            strengthNotes: "Pull focus.",
            aerobicCompleted: false,
            aerobicType: .bike,
            aerobicDurationMin: 28,
            aerobicIntensity: .zone2,
            aerobicNotes: "Steady ride.",
            mobilityCompleted: true,
            mobilityDurationMin: 12,
            mobilityFocusArea: .hips,
            mobilityNotes: "Hip flexors.",
            proteinAtLunch: true,
            carbAtLunch: true,
            fruitAtLunch: false,
            readingAtNight: true,
            alcoholConsumed: false,
            caffeineAfter2pm: true,
            createdAt: "2026-05-31T20:00:00Z",
            updatedAt: "2026-05-31T21:00:00Z"
        )
    }
}

