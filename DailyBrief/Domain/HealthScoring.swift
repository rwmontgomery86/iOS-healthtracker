import Foundation

struct DailyScores: Equatable {
    var outcome: Int
    var execution: Int
    var hps: Int
}

struct ExecutionFlags: Equatable {
    var strength: Bool
    var aerobic: Bool
    var mobility: Bool
    var stableLunch: Bool
    var readingAtNight: Bool
    var noAlcohol: Bool
    var noLateCaffeine: Bool
}

enum HealthScoring {
    static let walkQualifyingMinutes = 45
    static let otherAerobicQualifyingMinutes = 20

    private static func clamp<T: Comparable>(_ value: T, _ low: T, _ high: T) -> T {
        min(high, max(low, value))
    }

    static func sliderRatio(_ value: Int) -> Double {
        clamp(Double(value - 1) / 9.0, 0.0, 1.0)
    }

    static func computeOutcomeScore(_ checkIn: DailyCheckIn) -> Int {
        let positive =
            25.0 * sliderRatio(checkIn.energyScore) +
            25.0 * sliderRatio(checkIn.mentalClarityScore) +
            15.0 * sliderRatio(checkIn.sleepQualityScore) +
            15.0 * sliderRatio(checkIn.stressControlScore) +
            10.0 * sliderRatio(checkIn.mobilityScore) +
            (checkIn.hardCrash5pm ? 0.0 : 10.0)
        return clamp(Int(positive.rounded()), 0, 100)
    }

    static func stableEnergyLunch(_ checkIn: DailyCheckIn) -> Bool {
        checkIn.proteinAtLunch && checkIn.carbAtLunch && checkIn.fruitAtLunch
    }

    static func aerobicExecuted(_ checkIn: DailyCheckIn) -> Bool {
        if checkIn.aerobicCompleted {
            return true
        }
        guard let type = checkIn.aerobicType, let duration = checkIn.aerobicDurationMin else {
            return false
        }
        if type == .walk {
            return duration >= walkQualifyingMinutes
        }
        return duration >= otherAerobicQualifyingMinutes
    }

    static func executionFlags(_ checkIn: DailyCheckIn) -> ExecutionFlags {
        ExecutionFlags(
            strength: checkIn.strengthCompleted,
            aerobic: aerobicExecuted(checkIn),
            mobility: checkIn.mobilityCompleted,
            stableLunch: stableEnergyLunch(checkIn),
            readingAtNight: checkIn.readingAtNight,
            noAlcohol: !checkIn.alcoholConsumed,
            noLateCaffeine: !checkIn.caffeineAfter2pm
        )
    }

    static func computeExecutionScore(_ checkIn: DailyCheckIn) -> Int {
        let flags = executionFlags(checkIn)
        let values = [
            flags.strength,
            flags.aerobic,
            flags.mobility,
            flags.stableLunch,
            flags.readingAtNight,
            flags.noAlcohol,
            flags.noLateCaffeine
        ]
        let completed = values.filter { $0 }.count
        return Int((Double(completed) / 7.0 * 100.0).rounded())
    }

    static func computeHealthPerformanceScore(
        _ checkIn: DailyCheckIn,
        weights: ScoreWeights = .default
    ) -> Int {
        let outcome = computeOutcomeScore(checkIn)
        let execution = computeExecutionScore(checkIn)
        let share = Double(clamp(weights.outcomeShare, 0, 100)) / 100.0
        return Int((share * Double(outcome) + (1.0 - share) * Double(execution)).rounded())
    }

    static func computeDailyScores(
        _ checkIn: DailyCheckIn,
        weights: ScoreWeights = .default
    ) -> DailyScores {
        let outcome = computeOutcomeScore(checkIn)
        let execution = computeExecutionScore(checkIn)
        let hps = computeHealthPerformanceScore(checkIn, weights: weights)
        return DailyScores(outcome: outcome, execution: execution, hps: hps)
    }
}
