import SwiftUI

struct ProgressCardView: View {
    let level: TrainingLevel
    let lessonsCompleted: Int
    let totalLessons: Int
    let bestQuizScore: Double?
    let quizPassed: Bool

    var progress: Double {
        guard totalLessons > 0 else { return 0 }
        return Double(lessonsCompleted) / Double(totalLessons)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                LevelBadge(level: level)
                Spacer()
                ProgressRing(progress: progress, lineWidth: 5, color: level.color)
                    .frame(width: 44, height: 44)
            }

            Text(level.description)
                .font(.caption)
                .foregroundStyle(.secondary)

            HStack(spacing: 16) {
                // Lessons progress
                VStack(alignment: .leading, spacing: 2) {
                    Text("Lessons")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                    Text("\(lessonsCompleted)/\(totalLessons)")
                        .font(.subheadline.bold())
                }

                Divider()
                    .frame(height: 28)

                // Quiz score
                VStack(alignment: .leading, spacing: 2) {
                    Text("Quiz")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                    if let score = bestQuizScore {
                        HStack(spacing: 4) {
                            Text("\(Int(score * 100))%")
                                .font(.subheadline.bold())
                            if quizPassed {
                                Image(systemName: "checkmark.seal.fill")
                                    .foregroundStyle(Color.safetyGreen)
                                    .font(.caption)
                            }
                        }
                    } else {
                        Text("Not taken")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(level.displayName) level. \(lessonsCompleted) of \(totalLessons) lessons completed. Quiz: \(bestQuizScore.map { "\(Int($0 * 100)) percent" } ?? "not taken")")
    }
}

#Preview {
    VStack(spacing: 12) {
        ProgressCardView(
            level: .beginner,
            lessonsCompleted: 3,
            totalLessons: 5,
            bestQuizScore: 0.9,
            quizPassed: true
        )
        ProgressCardView(
            level: .intermediate,
            lessonsCompleted: 0,
            totalLessons: 6,
            bestQuizScore: nil,
            quizPassed: false
        )
    }
    .padding()
}
