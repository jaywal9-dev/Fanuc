import SwiftUI
import SwiftData

struct QuizView: View {
    let quiz: Quiz
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: QuizViewModel
    @State private var showResult = false

    init(quiz: Quiz) {
        self.quiz = quiz
        self._viewModel = State(initialValue: QuizViewModel(quiz: quiz))
    }

    var body: some View {
        VStack(spacing: 0) {
            // Progress bar
            VStack(spacing: 4) {
                ProgressView(value: viewModel.progress)
                    .tint(.fanucYellow)
                Text("Question \(viewModel.currentQuestionIndex + 1) of \(quiz.questions.count)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal)
            .padding(.top, 8)
            .accessibilityElement(children: .combine)
            .accessibilityLabel("Question \(viewModel.currentQuestionIndex + 1) of \(quiz.questions.count)")

            // Question content
            ScrollView {
                QuizQuestionView(viewModel: viewModel)
                    .padding()
                    .id(viewModel.currentQuestionIndex)
            }

            // Navigation buttons
            HStack(spacing: 16) {
                Button {
                    viewModel.previousQuestion()
                } label: {
                    Label("Previous", systemImage: "chevron.left")
                        .font(.subheadline.bold())
                }
                .disabled(!viewModel.canGoPrevious)

                Spacer()

                if viewModel.currentQuestionIndex == quiz.questions.count - 1 &&
                    viewModel.isCurrentQuestionAnswered {
                    Button {
                        viewModel.finishQuiz(modelContext: modelContext)
                        showResult = true
                    } label: {
                        Label("Finish Quiz", systemImage: "checkmark.circle.fill")
                            .font(.subheadline.bold())
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.fanucYellow)
                } else {
                    Button {
                        viewModel.nextQuestion()
                    } label: {
                        Label("Next", systemImage: "chevron.right")
                            .font(.subheadline.bold())
                    }
                    .disabled(!viewModel.canGoNext || !viewModel.isCurrentQuestionAnswered)
                }
            }
            .padding()
            .background(.bar)
        }
        .navigationTitle(quiz.title)
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $showResult) {
            QuizResultView(
                quiz: quiz,
                viewModel: viewModel,
                onRetake: {
                    showResult = false
                    viewModel = QuizViewModel(quiz: quiz)
                },
                onDismiss: {
                    dismiss()
                }
            )
        }
    }
}

#Preview {
    NavigationStack {
        QuizView(quiz: FanucBeginnerQuiz.quiz)
    }
    .modelContainer(for: [QuizResult.self], inMemory: true)
}
