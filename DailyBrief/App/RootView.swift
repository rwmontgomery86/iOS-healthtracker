import SwiftUI

struct RootView: View {
    @EnvironmentObject private var appModel: AppModel

    var body: some View {
        Group {
            switch appModel.phase {
            case .starting:
                LaunchStateView(title: "DailyBrief", message: "Opening today's check-in")
            case .failed(let message):
                ConfigurationErrorView(message: message)
            case .ready:
                if let repository = appModel.checkInRepository {
                    CheckInView(
                        repository: repository,
                        userID: appModel.userID
                    )
                } else {
                    LaunchStateView(title: "DailyBrief", message: "Preparing your dashboard")
                }
            }
        }
    }
}

private struct LaunchStateView: View {
    var title: String
    var message: String

    var body: some View {
        ZStack {
            DailyBriefTheme.paper.ignoresSafeArea()
            VStack(spacing: 12) {
                Text(title)
                    .font(.system(.largeTitle, design: .serif, weight: .semibold))
                    .foregroundStyle(DailyBriefTheme.ink)
                Text(message)
                    .font(.footnote.weight(.medium))
                    .foregroundStyle(DailyBriefTheme.muted)
            }
        }
    }
}

private struct ConfigurationErrorView: View {
    var message: String

    var body: some View {
        ZStack {
            DailyBriefTheme.paper.ignoresSafeArea()
            VStack(alignment: .leading, spacing: 14) {
                Text("Configuration needed")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(DailyBriefTheme.ink)
                Text(message)
                    .font(.body)
                    .foregroundStyle(DailyBriefTheme.muted)
                Text("Create Config/Local.xcconfig from Local.xcconfig.example, then rebuild.")
                    .font(.footnote.weight(.medium))
                    .foregroundStyle(DailyBriefTheme.accent)
            }
            .padding(24)
            .frame(maxWidth: 420, alignment: .leading)
            .background(DailyBriefTheme.surface)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .stroke(DailyBriefTheme.border)
            )
            .padding()
        }
    }
}
