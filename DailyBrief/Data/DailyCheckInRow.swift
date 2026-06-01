import Foundation

struct DailyCheckInRow: Codable, Equatable {
    var id: String
    var userID: String
    var date: String

    var energyScore: Int
    var mentalClarityScore: Int
    var sleepQualityScore: Int
    var stressControlScore: Int
    var mobilityScore: Int
    var hardCrash5pm: Bool
    var notes: String

    var strengthCompleted: Bool
    var strengthType: String?
    var strengthDurationMin: Int?
    var strengthNotes: String

    var aerobicCompleted: Bool
    var aerobicType: String?
    var aerobicDurationMin: Int?
    var aerobicIntensity: String?
    var aerobicNotes: String

    var mobilityCompleted: Bool
    var mobilityDurationMin: Int?
    var mobilityFocusArea: String?
    var mobilityNotes: String

    var proteinAtLunch: Bool
    var carbAtLunch: Bool
    var fruitAtLunch: Bool
    var readingAtNight: Bool
    var alcoholConsumed: Bool
    var caffeineAfter2pm: Bool

    var createdAt: String
    var updatedAt: String

    enum CodingKeys: String, CodingKey {
        case id
        case userID = "user_id"
        case date
        case energyScore = "energy_score"
        case mentalClarityScore = "mental_clarity_score"
        case sleepQualityScore = "sleep_quality_score"
        case stressControlScore = "stress_control_score"
        case mobilityScore = "mobility_score"
        case hardCrash5pm = "hard_crash_5pm"
        case notes
        case strengthCompleted = "strength_completed"
        case strengthType = "strength_type"
        case strengthDurationMin = "strength_duration_min"
        case strengthNotes = "strength_notes"
        case aerobicCompleted = "aerobic_completed"
        case aerobicType = "aerobic_type"
        case aerobicDurationMin = "aerobic_duration_min"
        case aerobicIntensity = "aerobic_intensity"
        case aerobicNotes = "aerobic_notes"
        case mobilityCompleted = "mobility_completed"
        case mobilityDurationMin = "mobility_duration_min"
        case mobilityFocusArea = "mobility_focus_area"
        case mobilityNotes = "mobility_notes"
        case proteinAtLunch = "protein_at_lunch"
        case carbAtLunch = "carb_at_lunch"
        case fruitAtLunch = "fruit_at_lunch"
        case readingAtNight = "reading_at_night"
        case alcoholConsumed = "alcohol_consumed"
        case caffeineAfter2pm = "caffeine_after_2pm"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }

    init(checkIn: DailyCheckIn, userID: String) {
        self.id = checkIn.id
        self.userID = userID
        self.date = checkIn.date
        self.energyScore = checkIn.energyScore
        self.mentalClarityScore = checkIn.mentalClarityScore
        self.sleepQualityScore = checkIn.sleepQualityScore
        self.stressControlScore = checkIn.stressControlScore
        self.mobilityScore = checkIn.mobilityScore
        self.hardCrash5pm = checkIn.hardCrash5pm
        self.notes = checkIn.notes
        self.strengthCompleted = checkIn.strengthCompleted
        self.strengthType = checkIn.strengthType?.rawValue
        self.strengthDurationMin = checkIn.strengthDurationMin
        self.strengthNotes = checkIn.strengthNotes
        self.aerobicCompleted = checkIn.aerobicCompleted
        self.aerobicType = checkIn.aerobicType?.rawValue
        self.aerobicDurationMin = checkIn.aerobicDurationMin
        self.aerobicIntensity = checkIn.aerobicIntensity?.rawValue
        self.aerobicNotes = checkIn.aerobicNotes
        self.mobilityCompleted = checkIn.mobilityCompleted
        self.mobilityDurationMin = checkIn.mobilityDurationMin
        self.mobilityFocusArea = checkIn.mobilityFocusArea?.rawValue
        self.mobilityNotes = checkIn.mobilityNotes
        self.proteinAtLunch = checkIn.proteinAtLunch
        self.carbAtLunch = checkIn.carbAtLunch
        self.fruitAtLunch = checkIn.fruitAtLunch
        self.readingAtNight = checkIn.readingAtNight
        self.alcoholConsumed = checkIn.alcoholConsumed
        self.caffeineAfter2pm = checkIn.caffeineAfter2pm
        self.createdAt = checkIn.createdAt
        self.updatedAt = checkIn.updatedAt
    }

    var checkIn: DailyCheckIn {
        DailyCheckIn(
            id: id,
            date: date,
            energyScore: energyScore,
            mentalClarityScore: mentalClarityScore,
            sleepQualityScore: sleepQualityScore,
            stressControlScore: stressControlScore,
            mobilityScore: mobilityScore,
            hardCrash5pm: hardCrash5pm,
            notes: notes,
            strengthCompleted: strengthCompleted,
            strengthType: strengthType.flatMap(StrengthType.init(rawValue:)),
            strengthDurationMin: strengthDurationMin,
            strengthNotes: strengthNotes,
            aerobicCompleted: aerobicCompleted,
            aerobicType: aerobicType.flatMap(AerobicType.init(rawValue:)),
            aerobicDurationMin: aerobicDurationMin,
            aerobicIntensity: aerobicIntensity.flatMap(AerobicIntensity.init(rawValue:)),
            aerobicNotes: aerobicNotes,
            mobilityCompleted: mobilityCompleted,
            mobilityDurationMin: mobilityDurationMin,
            mobilityFocusArea: mobilityFocusArea.flatMap(MobilityFocus.init(rawValue:)),
            mobilityNotes: mobilityNotes,
            proteinAtLunch: proteinAtLunch,
            carbAtLunch: carbAtLunch,
            fruitAtLunch: fruitAtLunch,
            readingAtNight: readingAtNight,
            alcoholConsumed: alcoholConsumed,
            caffeineAfter2pm: caffeineAfter2pm,
            createdAt: createdAt,
            updatedAt: updatedAt
        )
    }
}

