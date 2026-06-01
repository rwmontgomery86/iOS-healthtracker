import SwiftUI

struct SliderScoreRow: View {
    var title: String
    var helper: String
    @Binding var value: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .firstTextBaseline) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(DailyBriefTheme.ink)
                    Text(helper)
                        .font(.caption)
                        .foregroundStyle(DailyBriefTheme.faint)
                }
                Spacer()
                Text("\(value)/10")
                    .font(.headline.monospacedDigit())
                    .foregroundStyle(DailyBriefTheme.ink)
            }

            Slider(
                value: Binding(
                    get: { Double(value) },
                    set: { value = Int($0.rounded()) }
                ),
                in: 1...10,
                step: 1
            )
            .tint(DailyBriefTheme.accent)
        }
    }
}

struct MinutesSliderRow: View {
    var title: String
    var range: ClosedRange<Double>
    @Binding var value: Int?

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(DailyBriefTheme.ink)
                Spacer()
                Text("\(value ?? 0) min")
                    .font(.subheadline.monospacedDigit().weight(.semibold))
                    .foregroundStyle(DailyBriefTheme.muted)
            }
            Slider(
                value: Binding(
                    get: { Double(value ?? 0) },
                    set: { value = Int($0.rounded()) }
                ),
                in: range,
                step: 1
            )
            .tint(DailyBriefTheme.accent)
        }
    }
}

struct ToggleLine: View {
    var title: String
    var helper: String?
    var negative = false
    @Binding var isOn: Bool

    var body: some View {
        Toggle(isOn: $isOn) {
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 8) {
                    Text(title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(DailyBriefTheme.ink)
                    if negative, isOn {
                        Text("logged")
                            .font(.caption2.weight(.bold))
                            .textCase(.uppercase)
                            .foregroundStyle(DailyBriefTheme.bad)
                    }
                }
                if let helper {
                    Text(helper)
                        .font(.caption)
                        .foregroundStyle(DailyBriefTheme.faint)
                }
            }
        }
        .tint(negative && isOn ? DailyBriefTheme.bad : DailyBriefTheme.accent)
    }
}

struct EnumChipGroup<Option>: View where Option: CaseIterable & Identifiable & RawRepresentable & Equatable, Option.RawValue == String, Option.AllCases: RandomAccessCollection {
    var title: String
    @Binding var selection: Option?

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.caption.weight(.bold))
                .textCase(.uppercase)
                .tracking(0.8)
                .foregroundStyle(DailyBriefTheme.faint)

            FlowLayout(spacing: 8) {
                ForEach(Option.allCases) { option in
                    let isSelected = selection == option
                    Button {
                        selection = isSelected ? nil : option
                    } label: {
                        Text(option.rawValue)
                            .font(.subheadline.weight(.semibold))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(isSelected ? DailyBriefTheme.accent.opacity(0.16) : DailyBriefTheme.paper)
                            .foregroundStyle(isSelected ? DailyBriefTheme.ink : DailyBriefTheme.muted)
                            .clipShape(Capsule())
                            .overlay(
                                Capsule()
                                    .stroke(isSelected ? DailyBriefTheme.accent : DailyBriefTheme.border)
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

struct NotesField: View {
    var title: String
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.caption.weight(.bold))
                .textCase(.uppercase)
                .tracking(0.8)
                .foregroundStyle(DailyBriefTheme.faint)
            TextEditor(text: $text)
                .frame(minHeight: 72)
                .padding(10)
                .scrollContentBackground(.hidden)
                .background(DailyBriefTheme.paper)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .stroke(DailyBriefTheme.border)
                )
        }
    }
}

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) -> CGSize {
        let width = proposal.width ?? 320
        let rows = rows(for: subviews, width: width)
        let height = rows.reduce(CGFloat.zero) { partial, row in
            partial + row.height
        } + CGFloat(max(0, rows.count - 1)) * spacing
        return CGSize(width: width, height: height)
    }

    func placeSubviews(
        in bounds: CGRect,
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) {
        let rows = rows(for: subviews, width: bounds.width)
        var y = bounds.minY
        for row in rows {
            var x = bounds.minX
            for item in row.items {
                item.subview.place(
                    at: CGPoint(x: x, y: y),
                    proposal: ProposedViewSize(item.size)
                )
                x += item.size.width + spacing
            }
            y += row.height + spacing
        }
    }

    private func rows(for subviews: Subviews, width: CGFloat) -> [FlowRow] {
        var rows: [FlowRow] = []
        var current: [FlowItem] = []
        var currentWidth: CGFloat = 0
        var currentHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            let proposedWidth = current.isEmpty ? size.width : currentWidth + spacing + size.width
            if proposedWidth > width, !current.isEmpty {
                rows.append(FlowRow(items: current, height: currentHeight))
                current = [FlowItem(subview: subview, size: size)]
                currentWidth = size.width
                currentHeight = size.height
            } else {
                current.append(FlowItem(subview: subview, size: size))
                currentWidth = proposedWidth
                currentHeight = max(currentHeight, size.height)
            }
        }

        if !current.isEmpty {
            rows.append(FlowRow(items: current, height: currentHeight))
        }
        return rows
    }

    private struct FlowItem {
        var subview: LayoutSubview
        var size: CGSize
    }

    private struct FlowRow {
        var items: [FlowItem]
        var height: CGFloat
    }
}
