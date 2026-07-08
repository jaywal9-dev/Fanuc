import SwiftUI

struct LessonSectionView: View {
    let section: LessonSection

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(section.title)
                .font(.title2.bold())

            if let imageName = section.imageName {
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            markdownText(section.bodyText)
                .font(.body)
                .lineSpacing(4)

            if !section.keyPoints.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Key Points")
                        .font(.subheadline.bold())
                        .foregroundStyle(.fanucYellow)

                    ForEach(section.keyPoints, id: \.self) { point in
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "checkmark.diamond.fill")
                                .foregroundStyle(.fanucYellow)
                                .font(.caption)
                                .padding(.top, 3)
                            markdownText(point)
                                .font(.subheadline)
                        }
                    }
                }
                .padding()
                .background(.fanucYellow.opacity(0.1), in: RoundedRectangle(cornerRadius: 10))
            }

            if let tip = section.tip {
                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: "lightbulb.fill")
                        .foregroundStyle(.orange)
                    markdownText(tip)
                        .font(.subheadline)
                        .italic()
                }
                .padding()
                .background(.orange.opacity(0.1), in: RoundedRectangle(cornerRadius: 10))
            }
        }
    }

    private func markdownText(_ string: String) -> Text {
        if let attributed = try? AttributedString(markdown: string, options: .init(interpretedSyntax: .inlineOnlyPreservingWhitespace)) {
            return Text(attributed)
        }
        return Text(string)
    }
}

#Preview {
    ScrollView {
        LessonSectionView(section: LessonSection(
            id: "preview",
            title: "Sample Section",
            bodyText: "This is the body text of a lesson section. It explains concepts in detail.",
            imageName: nil,
            keyPoints: ["First key point", "Second key point", "Third key point"],
            tip: "This is a helpful tip for the learner."
        ))
        .padding()
    }
}
