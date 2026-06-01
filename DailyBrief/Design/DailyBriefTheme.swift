import SwiftUI

enum DailyBriefTheme {
    static let paper = Color(red: 0.969, green: 0.961, blue: 0.941)
    static let surface = Color(red: 1.0, green: 0.992, blue: 0.976)
    static let surfaceAlt = Color(red: 0.949, green: 0.937, blue: 0.906)
    static let ink = Color(red: 0.137, green: 0.129, blue: 0.110)
    static let muted = Color(red: 0.341, green: 0.325, blue: 0.290)
    static let faint = Color(red: 0.541, green: 0.518, blue: 0.475)
    static let border = Color(red: 0.784, green: 0.757, blue: 0.698)
    static let accent = Color(red: 0.231, green: 0.435, blue: 0.690)
    static let good = Color(red: 0.157, green: 0.506, blue: 0.357)
    static let warn = Color(red: 0.624, green: 0.412, blue: 0.071)
    static let bad = Color(red: 0.690, green: 0.176, blue: 0.125)
}

struct SectionPanel<Content: View>: View {
    var title: String
    var eyebrow: String?
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 3) {
                if let eyebrow {
                    Text(eyebrow)
                        .font(.caption2.weight(.bold))
                        .textCase(.uppercase)
                        .tracking(1.2)
                        .foregroundStyle(DailyBriefTheme.accent)
                }
                Text(title)
                    .font(.headline)
                    .foregroundStyle(DailyBriefTheme.ink)
            }

            content
        }
        .padding(18)
        .background(DailyBriefTheme.surface)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(DailyBriefTheme.border.opacity(0.9))
        )
    }
}

struct DividerLine: View {
    var body: some View {
        Rectangle()
            .fill(DailyBriefTheme.border.opacity(0.8))
            .frame(height: 1)
    }
}
