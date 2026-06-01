import Foundation

struct ScoreWeights: Equatable {
    var outcomeShare: Int

    static let `default` = ScoreWeights(outcomeShare: 60)
}

struct HealthTargets: Equatable {
    var energy: Int
    var mentalClarity: Int
    var sleepQuality: Int
    var stressControl: Int
    var mobility: Int
    var strengthPerWeek: Int
    var aerobicPerWeek: Int
    var mobilityPerWeek: Int
    var stableLunchPerWeek: Int
    var readingAtNightPerWeek: Int
    var noAlcoholDaysPerWeek: Int
    var noLateCaffeineDaysPerWeek: Int
    var maxCrashesPerWeek: Int

    static let `default` = HealthTargets(
        energy: 8,
        mentalClarity: 8,
        sleepQuality: 8,
        stressControl: 8,
        mobility: 8,
        strengthPerWeek: 3,
        aerobicPerWeek: 3,
        mobilityPerWeek: 5,
        stableLunchPerWeek: 5,
        readingAtNightPerWeek: 5,
        noAlcoholDaysPerWeek: 5,
        noLateCaffeineDaysPerWeek: 6,
        maxCrashesPerWeek: 2
    )
}

struct HealthSettings: Equatable {
    var targets: HealthTargets
    var weights: ScoreWeights

    static let `default` = HealthSettings(
        targets: .default,
        weights: .default
    )
}

