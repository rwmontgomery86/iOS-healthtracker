import Foundation

enum DateISO {
    static func today(calendar: Calendar = .current) -> String {
        dateString(from: Date(), calendar: calendar)
    }

    static func dateString(from date: Date, calendar: Calendar = .current) -> String {
        let components = calendar.dateComponents([.year, .month, .day], from: date)
        let year = components.year ?? 1970
        let month = components.month ?? 1
        let day = components.day ?? 1
        return String(format: "%04d-%02d-%02d", year, month, day)
    }

    static func nowDateTime() -> String {
        ISO8601DateFormatter().string(from: Date())
    }
}

