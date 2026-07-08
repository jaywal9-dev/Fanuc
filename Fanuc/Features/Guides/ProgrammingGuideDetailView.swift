import SwiftUI

struct ProgrammingGuideDetailView: View {
    let guide: ProgrammingGuide
    var scrollToStepID: String? = nil

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    header

                    disclaimerBanner

                    ForEach(guide.steps) { step in
                        stepView(step)
                            .id(step.id)
                    }
                }
                .padding()
            }
            .onAppear {
                if let stepID = scrollToStepID {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                        withAnimation {
                            proxy.scrollTo(stepID, anchor: .top)
                        }
                    }
                }
            }
        }
        .navigationTitle(guide.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                LevelBadge(level: guide.level)
                Label(guide.category.displayName, systemImage: guide.category.systemImage)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Text(guide.summary)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            if !guide.tags.isEmpty {
                FlowLayout(spacing: 6) {
                    ForEach(guide.tags, id: \.self) { tag in
                        Text(tag)
                            .font(.caption2)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(.fanucYellow.opacity(0.15), in: Capsule())
                    }
                }
            }
        }
        .padding(.bottom, 4)
    }

    private var disclaimerBanner: some View {
        HStack(spacing: 8) {
            Image(systemName: "info.circle.fill")
                .foregroundStyle(.orange)
            Text("For training reference only. Verify procedures against official FANUC documentation before operating equipment.")
                .font(.caption2)
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.orange.opacity(0.1), in: RoundedRectangle(cornerRadius: 8))
    }

    private func stepView(_ step: GuideStep) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top, spacing: 12) {
                Text("\(step.stepNumber)")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(width: 32, height: 32)
                    .background(Circle().fill(.fanucYellow))

                Text(step.title)
                    .font(.headline)
                    .padding(.top, 4)
            }

            markdownText(step.body)
                .font(.body)

            if let code = step.codeExample {
                codeBlock(code)
            }

            if let warning = step.warning {
                callout(icon: "exclamationmark.triangle.fill", color: .safetyRed, text: warning)
            }

            if let tip = step.tip {
                callout(icon: "lightbulb.fill", color: .fanucYellow, text: tip)
            }

            Divider()
        }
    }

    private func codeBlock(_ code: String) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            Text(code)
                .font(.system(.caption, design: .monospaced))
                .padding(12)
        }
        .background(.black.opacity(0.05), in: RoundedRectangle(cornerRadius: 8))
    }

    private func callout(icon: String, color: Color, text: String) -> some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: icon)
                .foregroundStyle(color)
                .font(.subheadline)
            markdownText(text)
                .font(.caption)
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(color.opacity(0.1), in: RoundedRectangle(cornerRadius: 8))
    }

    private func markdownText(_ string: String) -> Text {
        if let attributed = try? AttributedString(markdown: string, options: .init(interpretedSyntax: .inlineOnlyPreservingWhitespace)) {
            return Text(attributed)
        }
        return Text(string)
    }
}

// Simple flow layout for tags
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = arrange(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = arrange(proposal: proposal, subviews: subviews)
        for (index, position) in result.positions.enumerated() {
            subviews[index].place(at: CGPoint(x: bounds.minX + position.x, y: bounds.minY + position.y), proposal: .unspecified)
        }
    }

    private func arrange(proposal: ProposedViewSize, subviews: Subviews) -> (size: CGSize, positions: [CGPoint]) {
        let maxWidth = proposal.width ?? .infinity
        var positions: [CGPoint] = []
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0
        var maxX: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > maxWidth, x > 0 {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            positions.append(CGPoint(x: x, y: y))
            rowHeight = max(rowHeight, size.height)
            x += size.width + spacing
            maxX = max(maxX, x)
        }

        return (CGSize(width: maxX, height: y + rowHeight), positions)
    }
}

#Preview {
    NavigationStack {
        ProgrammingGuideDetailView(guide: FanucProgrammingGuides.createNewProgram)
    }
}
