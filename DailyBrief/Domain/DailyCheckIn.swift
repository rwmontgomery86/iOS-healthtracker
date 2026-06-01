import Foundation

enum StrengthType: String, CaseIterable, Codable, Identifiable {
    case upperBody = "Upper body"
    case lowerBody = "Lower body"
    case core = "Core"

    var id: String { rawValue }
}

enum AerobicType: String, CaseIterable, Codable, Identifiable {
    case walk = "Walk"
    case hike = "Hike"
    case bike = "Bike"
    case jog = "Jog"

    var id: String { rawValue }
}

enum AerobicIntensity: String, CaseIterable, Codable, Identifiable {
    case easy = "Easy"
    case zone2 = "Zone 2"
    case hard = "Hard"

    var id: String { rawValue }
}

enum MobilityFocus: String, CaseIterable, Codable, Identifiable {
    case fullBody = "Full body"
    case hips = "Hips"
    case back = "Back"
    case shoulders = "Shoulders"
    case ankles = "Ankles"
    case other = "Other"

    var id: String { rawValue }
}

struct DailyCheckIn: Identifiable, Equatable {
    var id: String
    var date: String

    var energyScore: Int
    var mentalClarityScore: Int
    var sleepQualityScore: Int
    var stressControlScore: Int
    var mobilityScore: Int
    var hardCrash5pm: Bool
    var notes: String

    var strengthCompleted: Bool
    var strengthType: StrengthType?
    var strengthDurationMin: Int?
    var strengthNotes: String

    var aerobicCompleted: Bool
    var aerobicType: AerobicType?
    var aerobicDurationMin: Int?
    var aerobicIntensity: AerobicIntensity?
    var aerobicNotes: String

    var mobilityCompleted: Bool
    var mobilityDurationMin: Int?
    var mobilityFocusArea: MobilityFocus?
    var mobilityNotes: String

    var proteinAtLunch: Bool
    var carbAtLunch: Bool
    var fruitAtLunch: Bool
    var readingAtNight: Bool
    var alcoholConsumed: Bool
    var caffeineAfter2pm: Bool

    var createdAt: String
    var updatedAt: String

    static func empty(date: String = DateISO.today()) -> DailyCheckIn {
        let now = DateISO.nowDateTime()
        return DailyCheckIn(
            id: UUID().uuidString.lowercased(),
            date: date,
            energyScore: 6,
            mentalClarityScore: 6,
            sleepQualityScore: 6,
            stressControlScore: 6,
            mobilityScore: 6,
            hardCrash5pm: false,
            notes: "",
            strengthCompleted: false,
            strengthType: nil,
            strengthDurationMin: nil,
            strengthNotes: "",
            aerobicCompleted: false,
            aerobicType: nil,
            aerobicDurationMin: nil,
            aerobicIntensity: nil,
            aerobicNotes: "",
            mobilityCompleted: false,
            mobilityDurationMin: nil,
            mobilityFocusArea: nil,
            mobilityNotes: "",
            proteinAtLunch: false,
            carbAtLunch: false,
            fruitAtLunch: false,
            readingAtNight: false,
            alcoholConsumed: false,
            caffeineAfter2pm: false,
            createdAt: now,
            updatedAt: now
        )
    }
}

