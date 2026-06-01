import SwiftUI

struct CheckInView: View {
    @StateObject private var viewModel: CheckInViewModel

    init(
        repository: DailyCheckInRepository,
        userID: String
    ) {
        _viewModel = StateObject(
            wrappedValue: CheckInViewModel(repository: repository, userID: userID)
        )
    }

    var body: some View {
        NavigationStack {
            ZStack {
                DailyBriefTheme.paper.ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 18) {
                        ScoreHeaderView(
                            scores: viewModel.scores,
                            isLoading: viewModel.isLoading
                        )

                        if let message = viewModel.statusMessage {
                            StatusBanner(message: message, tone: .good)
                        }
                        if let message = viewModel.errorMessage {
                            StatusBanner(message: message, tone: .bad)
                        }

                        outcomeSection
                        habitSection
                        recoverySection
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 18)
                    .padding(.bottom, 110)
                }
            }
            .navigationTitle("DailyBrief")
            .navigationBarTitleDisplayMode(.inline)
            .safeAreaInset(edge: .bottom) {
                saveBar
            }
            .task {
                await viewModel.loadToday()
            }
        }
    }

    private var outcomeSection: some View {
        SectionPanel(title: "Outcome", eyebrow: "How you felt") {
            VStack(spacing: 18) {
                SliderScoreRow(
                    title: "Energy",
                    helper: "1 drained, 10 surging",
                    value: $viewModel.draft.energyScore
                )
                DividerLine()
                SliderScoreRow(
                    title: "Mental clarity",
                    helper: "Focus, decision quality, recall",
                    value: $viewModel.draft.mentalClarityScore
                )
                DividerLine()
                SliderScoreRow(
                    title: "Sleep quality",
                    helper: "Subjective rest, not just hours",
                    value: $viewModel.draft.sleepQualityScore
                )
                DividerLine()
                SliderScoreRow(
                    title: "Stress control",
                    helper: "How well you held the day",
                    value: $viewModel.draft.stressControlScore
                )
                DividerLine()
                SliderScoreRow(
                    title: "Mobility / stiffness",
                    helper: "Higher means looser and less stiff",
                    value: $viewModel.draft.mobilityScore
                )
                DividerLine()
                ToggleLine(
                    title: "Hard 5 pm crash",
                    helper: "A hard energy crash in the late afternoon",
                    negative: true,
                    isOn: $viewModel.draft.hardCrash5pm
                )
                NotesField(title: "Daily notes", text: $viewModel.draft.notes)
            }
        }
    }

    private var habitSection: some View {
        VStack(spacing: 18) {
            strengthPanel
            aerobicPanel
            mobilityPanel
            lunchPanel
        }
    }

    private var strengthPanel: some View {
        SectionPanel(title: "Strength", eyebrow: "Movement") {
            VStack(spacing: 16) {
                ToggleLine(
                    title: "Completed",
                    helper: viewModel.flags.strength ? "Counts toward execution today" : "Turn on when this session is done",
                    isOn: $viewModel.draft.strengthCompleted
                )
                if viewModel.draft.strengthCompleted {
                    DividerLine()
                    EnumChipGroup<StrengthType>(
                        title: "Type",
                        selection: $viewModel.draft.strengthType
                    )
                    MinutesSliderRow(
                        title: "Duration",
                        range: 0...90,
                        value: $viewModel.draft.strengthDurationMin
                    )
                    NotesField(title: "Strength notes", text: $viewModel.draft.strengthNotes)
                }
            }
        }
    }

    private var aerobicPanel: some View {
        SectionPanel(title: "Aerobic", eyebrow: "Movement") {
            VStack(spacing: 16) {
                ToggleLine(
                    title: "Completed",
                    helper: viewModel.flags.aerobic ? "Counts toward execution today" : "Walks qualify at 45 min, other aerobic work at 20 min",
                    isOn: $viewModel.draft.aerobicCompleted
                )
                DividerLine()
                EnumChipGroup<AerobicType>(
                    title: "Type",
                    selection: $viewModel.draft.aerobicType
                )
                EnumChipGroup<AerobicIntensity>(
                    title: "Intensity",
                    selection: $viewModel.draft.aerobicIntensity
                )
                MinutesSliderRow(
                    title: "Duration",
                    range: 0...120,
                    value: $viewModel.draft.aerobicDurationMin
                )
                NotesField(title: "Aerobic notes", text: $viewModel.draft.aerobicNotes)
            }
        }
    }

    private var mobilityPanel: some View {
        SectionPanel(title: "Mobility", eyebrow: "Movement") {
            VStack(spacing: 16) {
                ToggleLine(
                    title: "Completed",
                    helper: viewModel.flags.mobility ? "Counts toward execution today" : "Short daily work beats long and rare",
                    isOn: $viewModel.draft.mobilityCompleted
                )
                if viewModel.draft.mobilityCompleted {
                    DividerLine()
                    EnumChipGroup<MobilityFocus>(
                        title: "Focus area",
                        selection: $viewModel.draft.mobilityFocusArea
                    )
                    MinutesSliderRow(
                        title: "Duration",
                        range: 0...40,
                        value: $viewModel.draft.mobilityDurationMin
                    )
                    NotesField(title: "Mobility notes", text: $viewModel.draft.mobilityNotes)
                }
            }
        }
    }

    private var lunchPanel: some View {
        SectionPanel(title: "Stable-energy lunch", eyebrow: "Fuel") {
            VStack(spacing: 14) {
                ToggleLine(
                    title: "All three lunch pieces",
                    helper: "Protein, smart carb, and fruit or veg are required for the lunch habit to count",
                    isOn: Binding(
                        get: { viewModel.flags.stableLunch },
                        set: { newValue in
                            viewModel.draft.proteinAtLunch = newValue
                            viewModel.draft.carbAtLunch = newValue
                            viewModel.draft.fruitAtLunch = newValue
                        }
                    )
                )
                DividerLine()
                ToggleLine(
                    title: "Protein",
                    helper: nil,
                    isOn: $viewModel.draft.proteinAtLunch
                )
                ToggleLine(
                    title: "Smart carb",
                    helper: nil,
                    isOn: $viewModel.draft.carbAtLunch
                )
                ToggleLine(
                    title: "Fruit / veg",
                    helper: nil,
                    isOn: $viewModel.draft.fruitAtLunch
                )
            }
        }
    }

    private var recoverySection: some View {
        SectionPanel(title: "Recovery and anti-goals", eyebrow: "Evening") {
            VStack(spacing: 14) {
                ToggleLine(
                    title: "Read at night",
                    helper: "Wind-down reading instead of screens",
                    isOn: $viewModel.draft.readingAtNight
                )
                DividerLine()
                ToggleLine(
                    title: "Alcohol consumed",
                    helper: "Anti-goal: a clean day counts when this is off",
                    negative: true,
                    isOn: $viewModel.draft.alcoholConsumed
                )
                DividerLine()
                ToggleLine(
                    title: "Caffeine after 2 pm",
                    helper: "Anti-goal: protects sleep quality",
                    negative: true,
                    isOn: $viewModel.draft.caffeineAfter2pm
                )
            }
        }
    }

    private var saveBar: some View {
        VStack(spacing: 10) {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Execution \(viewModel.scores.execution) / Outcome \(viewModel.scores.outcome)")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(DailyBriefTheme.muted)
                    Text("Saves directly to Supabase")
                        .font(.caption2)
                        .foregroundStyle(DailyBriefTheme.faint)
                }
                Spacer()
                Button {
                    Task {
                        await viewModel.save()
                    }
                } label: {
                    HStack(spacing: 8) {
                        if viewModel.isSaving {
                            ProgressView()
                                .tint(.white)
                        }
                        Text(viewModel.isSaving ? "Saving" : "Save")
                    }
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 22)
                    .padding(.vertical, 13)
                    .background(DailyBriefTheme.accent)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
                .disabled(viewModel.isSaving)
            }
            .padding(.horizontal, 18)
            .padding(.top, 14)
            .padding(.bottom, 12)
            .background(.ultraThinMaterial)
            .overlay(alignment: .top) {
                DividerLine()
            }
        }
    }
}

private enum StatusTone {
    case good
    case bad
}

private struct StatusBanner: View {
    var message: String
    var tone: StatusTone

    var body: some View {
        Text(message)
            .font(.footnote.weight(.semibold))
            .foregroundStyle(tone == .good ? DailyBriefTheme.good : DailyBriefTheme.bad)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
            .background(tone == .good ? DailyBriefTheme.good.opacity(0.10) : DailyBriefTheme.bad.opacity(0.10))
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}
