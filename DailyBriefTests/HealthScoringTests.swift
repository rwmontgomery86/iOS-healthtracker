import XCTest
@testable import DailyBrief

final class HealthScoringTests: XCTestCase {
    func testSliderRatioClampsAndScalesLikeWebApp() {
        XCTAssertEqual(HealthScoring.sliderRatio(1), 0, accuracy: 0.0001)
        XCTAssertEqual(HealthScoring.sliderRatio(10), 1, accuracy: 0.0001)
        XCTAssertEqual(HealthScoring.sliderRatio(0), 0, accuracy: 0.0001)
        XCTAssertEqual(HealthScoring.sliderRatio(11), 1, accuracy: 0.0001)
        XCTAssertEqual(HealthScoring.sliderRatio(6), 5.0 / 9.0, accuracy: 0.0001)
    }

    func testDefaultEmptyCheckInScoresMatchWebDefaults() {
        let checkIn = DailyCheckIn.empty(date: "2026-05-31")
        XCTAssertEqual(HealthScoring.computeOutcomeScore(checkIn), 60)
        XCTAssertEqual(HealthScoring.computeExecutionScore(checkIn), 29)
        XCTAssertEqual(HealthScoring.computeHealthPerformanceScore(checkIn), 48)
    }

    func testStableEnergyLunchRequiresAllThreePieces() {
        var checkIn = DailyCheckIn.empty(date: "2026-05-31")
        checkIn.proteinAtLunch = true
        checkIn.carbAtLunch = true
        checkIn.fruitAtLunch = false
        XCTAssertFalse(HealthScoring.stableEnergyLunch(checkIn))

        checkIn.fruitAtLunch = true
        XCTAssertTrue(HealthScoring.stableEnergyLunch(checkIn))
    }

    func testAerobicQualificationUsesCanonicalDurationRules() {
        var checkIn = DailyCheckIn.empty(date: "2026-05-31")
        checkIn.aerobicCompleted = false
        checkIn.aerobicType = .walk
        checkIn.aerobicDurationMin = 44
        XCTAssertFalse(HealthScoring.aerobicExecuted(checkIn))

        checkIn.aerobicDurationMin = 45
        XCTAssertTrue(HealthScoring.aerobicExecuted(checkIn))

        checkIn.aerobicType = .bike
        checkIn.aerobicDurationMin = 19
        XCTAssertFalse(HealthScoring.aerobicExecuted(checkIn))

        checkIn.aerobicDurationMin = 20
        XCTAssertTrue(HealthScoring.aerobicExecuted(checkIn))
    }

    func testExecutionScoreCountsSevenFlagsEqually() {
        var checkIn = DailyCheckIn.empty(date: "2026-05-31")
        checkIn.strengthCompleted = true
        checkIn.aerobicCompleted = true
        checkIn.mobilityCompleted = true
        checkIn.proteinAtLunch = true
        checkIn.carbAtLunch = true
        checkIn.fruitAtLunch = true
        checkIn.readingAtNight = true
        checkIn.alcoholConsumed = false
        checkIn.caffeineAfter2pm = false

        XCTAssertEqual(HealthScoring.computeExecutionScore(checkIn), 100)
    }
}

