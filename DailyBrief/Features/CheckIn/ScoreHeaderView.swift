import SwiftUI

struct ScoreHeaderView: View {
    var scores: DailyScores
    var isLoading: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(alignment: .firstTextBaseline) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("Today")
                        .font(.caption.weight(.bold))
                        .textCase(.uppercase)
                        .tracking(1.3)
                        .foregroundStyle(DailyBriefTheme.accent)
                    Text("Daily Check-In")
                        .font(.system(.largeTitle, design: .serif, weight: .semibold))
                        .foregroundStyle(DailyBriefTheme.ink)
                }
                Spacer()
                if isLoading {
                    ProgressView()
                }
            }

            HStack(spacing: 12) {
                ScoreTile(title: "HPS", value: scores.hps, prominent: true)
                ScoreTile(title: "Outcome", value: scores.outcome)
                ScoreTile(title: "Execution", value: scores.execution)
            }
        }
        .padding(20)
        .background(DailyBriefTheme.surface)
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .stroke(DailyBriefTheme.border)
        )
    }
}

private struct ScoreTile: View {
    var title: String
    var value: Int
    var prominent = false

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("\(value)")
                .font(.system(size: prominent ? 42 : 26, weight: .semibold, design: .serif))
                .foregroundStyle(prominent ? DailyBriefTheme.accent : DailyBriefTheme.ink)
                .monospacedDigit()
            Text(title)
                .font(.caption2.weight(.bold))
                .textCase(.uppercase)
                .tracking(0.9)
                .foregroundStyle(DailyBriefTheme.faint)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(DailyBriefTheme.surfaceAlt.opacity(0.75))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

