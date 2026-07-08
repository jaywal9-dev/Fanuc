import SwiftUI
import SwiftData

struct QuizResultView: View {
    let quiz: Quiz
    let viewModel: QuizViewModel
    let onRetake: () -> Void
    let onDismiss: () -> Void
    @Query(sort: \QuizResult.dateTaken, order: .reverse) private var allResults: [QuizResult]

    private var pastAttempts: [QuizResult] {
        allResults.filter { $0.quizID == quiz.id }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Score display
                VStack(spacing: 12) {
                    Image(systemName: viewModel.passed ? "trophy.fill" : "arrow.clockwise.circle.fill")
                        .font(.system(size: 60))
                        .foregroundStyle(viewModel.passed ? .fanucYellow : .orange)

                    Text(viewModel.passed ? "Congratulations!" : "Keep Practicing!")
                        .font(.title.bold())

                    Text("\(viewModel.correctCount) out of \(quiz.questions.count) correct")
                        .font(.title2)

                    ProgressRing(
                        progress: viewModel.score,
                        lineWidth: 10,
                        color: viewModel.passed ? .safetyGreen : .orange
                    )
                    .frame(width: 100, height: 100)

                    Text(viewModel.passed ? "PASSED" : "NOT PASSED")
                        .font(.headline.bold())
                        .foregroundStyle(viewModel.passed ? .safetyGreen : .safetyRed)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 8)
                        .background(
                            (viewModel.passed ? Color.safetyGreen : Color.safetyRed).opacity(0.15),
                            in: Capsule()
                        )

                    Text("Passing score: \(Int(quiz.passingScore * 100))%")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .accessibilityElement(children: .combine)
                .accessibilityLabel("Quiz result: \(viewModel.correctCount) out of \(quiz.questions.count) correct. \(Int(viewModel.score * 100)) percent. \(viewModel.passed ? "Passed" : "Not passed")")

                // Score history
                if pastAttempts.count > 1 {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Score History")
                            .font(.headline)

                        HStack(alignment: .bottom, spacing: 4) {
                            ForEach(Array(pastAttempts.suffix(10).reversed().enumerated()), id: \.offset) { index, result in
                                VStack(spacing: 4) {
                                    RoundedRectangle(cornerRadius: 3)
                                        .fill(result.passed ? Color.safetyGreen : Color.orange)
                                        .frame(width: 24, height: max(8, CGFloat(result.score) * 80))
                                    Text("\(Int(result.score * 100))")
                                        .font(.system(size: 9))
                                        .foregroundStyle(.secondary)
                                }
                            }
                            Spacer()
                        }
                        .frame(height: 100, alignment: .bottom)

                        Text("Last \(min(pastAttempts.count, 10)) attempts")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
                }

                Divider()

                // Review answers
                VStack(alignment: .leading, spacing: 16) {
                    Text("Review Answers")
                        .font(.headline)

                    ForEach(Array(quiz.questions.enumerated()), id: \.element.id) { index, question in
                        let selectedAnswer = viewModel.selectedAnswers[index]
                        let isCorrect = selectedAnswer == question.correctAnswerIndex
                        let wasAnswered = selectedAnswer != nil

                        VStack(alignment: .leading, spacing: 6) {
                            HStack(alignment: .top) {
                                Image(systemName: isCorrect ? "checkmark.circle.fill" : (wasAnswered ? "xmark.circle.fill" : "questionmark.circle.fill"))
                                    .foregroundStyle(isCorrect ? .safetyGreen : (wasAnswered ? .safetyRed : .secondary))
                                Text("Q\(index + 1): \(question.questionText)")
                                    .font(.subheadline.bold())
                            }

                            if !isCorrect, let selected = selectedAnswer,
                               selected >= 0, selected < question.answers.count {
                                Text("Your answer: \(question.answers[selected])")
                                    .font(.caption)
                                    .foregroundStyle(.safetyRed)
                            } else if !wasAnswered {
                                Text("Not answered")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }

                            Text("Correct: \(question.answers[question.correctAnswerIndex])")
                                .font(.caption)
                                .foregroundStyle(.safetyGreen)

                            Text(question.explanation)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .padding(.top, 2)
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            (isCorrect ? Color.safetyGreen : Color.safetyRed).opacity(0.05),
                            in: RoundedRectangle(cornerRadius: 8)
                        )
                    }
                }

                // Action buttons
                VStack(spacing: 12) {
                    if !viewModel.passed {
                        Button {
                            onRetake()
                        } label: {
                            Label("Retake Quiz", systemImage: "arrow.clockwise")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.fanucYellow)
                    }

                    Button {
                        onDismiss()
                    } label: {
                        Text("Back to Quizzes")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                    }
                    .buttonStyle(.bordered)
                }
            }
            .padding()
        }
        .navigationTitle("Quiz Results")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    let vm = QuizViewModel(quiz: FanucBeginnerQuiz.quiz)
    NavigationStack {
        QuizResultView(
            quiz: FanucBeginnerQuiz.quiz,
            viewModel: vm,
            onRetake: {},
            onDismiss: {}
        )
    }
}
