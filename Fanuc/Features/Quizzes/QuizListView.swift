import SwiftUI
import SwiftData

struct QuizListView: View {
    private let brand = FanucBrandProvider()
    @Query(sort: \QuizResult.dateTaken, order: .reverse) private var quizResults: [QuizResult]

    var body: some View {
        List {
            ForEach(TrainingLevel.allCases) { level in
                if let quiz = brand.quiz(for: level) {
                    Section {
                        let isUnlocked = isQuizUnlocked(level: level)
                        let bestResult = bestResult(for: quiz.id)

                        NavigationLink(destination: QuizView(quiz: quiz)) {
                            HStack(spacing: 14) {
                                // Lock/unlock icon
                                Image(systemName: isUnlocked ? "lock.open.fill" : "lock.fill")
                                    .font(.title2)
                                    .foregroundStyle(isUnlocked ? level.color : .secondary)
                                    .frame(width: 36)

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(quiz.title)
                                        .font(.headline)
                                    Text("\(quiz.questions.count) questions \u{2022} \(Int(quiz.passingScore * 100))% to pass")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)

                                    if let best = bestResult {
                                        HStack(spacing: 8) {
                                            Label("Best: \(Int(best.score * 100))%", systemImage: "star.fill")
                                                .foregroundStyle(best.passed ? .safetyGreen : .orange)
                                            if best.passed {
                                                Image(systemName: "checkmark.seal.fill")
                                                    .foregroundStyle(.safetyGreen)
                                            }
                                        }
                                        .font(.caption.bold())
                                    }
                                }

                                Spacer()

                                if let best = bestResult {
                                    ProgressRing(
                                        progress: best.score,
                                        lineWidth: 4,
                                        color: best.passed ? .safetyGreen : .orange
                                    )
                                    .frame(width: 40, height: 40)
                                }
                            }
                            .opacity(isUnlocked ? 1.0 : 0.5)
                        }
                        .disabled(!isUnlocked)
                    } header: {
                        LevelBadge(level: level)
                    }
                }
            }
        }
        .navigationTitle("Quizzes")
    }

    // MARK: - Quiz Locking Logic

    private func isQuizUnlocked(level: TrainingLevel) -> Bool {
        switch level {
        case .beginner:
            return true
        case .intermediate:
            return hasPassedQuiz(id: "fanuc.beginner.quiz")
        case .advanced:
            return hasPassedQuiz(id: "fanuc.intermediate.quiz")
        }
    }

    private func hasPassedQuiz(id: String) -> Bool {
        quizResults.contains { $0.quizID == id && $0.passed }
    }

    private func bestResult(for quizID: String) -> QuizResult? {
        quizResults
            .filter { $0.quizID == quizID }
            .max { $0.score < $1.score }
    }
}

#Preview {
    NavigationStack {
        QuizListView()
    }
    .modelContainer(for: [QuizResult.self], inMemory: true)
}
