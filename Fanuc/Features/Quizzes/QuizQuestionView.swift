import SwiftUI

struct QuizQuestionView: View {
    var viewModel: QuizViewModel

    var body: some View {
        let question = viewModel.currentQuestion
        let selectedAnswer = viewModel.selectedAnswers[viewModel.currentQuestionIndex]
        let isAnswered = selectedAnswer != nil

        VStack(alignment: .leading, spacing: 20) {
            // Question text
            Text(question.questionText)
                .font(.title3.bold())
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityLabel("Question: \(question.questionText)")

            // Answer buttons
            VStack(spacing: 10) {
                ForEach(Array(question.answers.enumerated()), id: \.offset) { index, answer in
                    Button {
                        viewModel.selectAnswer(index)
                    } label: {
                        HStack(alignment: .top, spacing: 12) {
                            // Letter label
                            Text(["A", "B", "C", "D"][index])
                                .font(.headline.bold())
                                .foregroundStyle(answerLetterColor(index: index, selected: selectedAnswer, correct: question.correctAnswerIndex, isAnswered: isAnswered))
                                .frame(width: 32, height: 32)
                                .background(answerLetterBackground(index: index, selected: selectedAnswer, correct: question.correctAnswerIndex, isAnswered: isAnswered))
                                .clipShape(Circle())

                            Text(answer)
                                .font(.body)
                                .foregroundStyle(.primary)
                                .multilineTextAlignment(.leading)
                                .frame(maxWidth: .infinity, alignment: .leading)

                            if isAnswered {
                                if index == question.correctAnswerIndex {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundStyle(.safetyGreen)
                                } else if index == selectedAnswer {
                                    Image(systemName: "xmark.circle.fill")
                                        .foregroundStyle(.safetyRed)
                                }
                            }
                        }
                        .padding(12)
                        .background(
                            answerBackground(index: index, selected: selectedAnswer, correct: question.correctAnswerIndex, isAnswered: isAnswered),
                            in: RoundedRectangle(cornerRadius: 10)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(answerBorder(index: index, selected: selectedAnswer, correct: question.correctAnswerIndex, isAnswered: isAnswered), lineWidth: 2)
                        )
                    }
                    .disabled(isAnswered)
                    .accessibilityLabel("Answer \(["A", "B", "C", "D"][index]): \(answer)\(isAnswered && index == question.correctAnswerIndex ? ", correct answer" : "")\(isAnswered && index == selectedAnswer && index != question.correctAnswerIndex ? ", incorrect" : "")")
                }
            }

            // Explanation
            if viewModel.showExplanation {
                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: "info.circle.fill")
                        .foregroundStyle(.blue)
                    Text(question.explanation)
                        .font(.subheadline)
                }
                .padding()
                .background(.blue.opacity(0.1), in: RoundedRectangle(cornerRadius: 10))
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .animation(.easeInOut(duration: 0.3), value: viewModel.showExplanation)
    }

    // MARK: - Styling Helpers

    private func answerLetterColor(index: Int, selected: Int?, correct: Int, isAnswered: Bool) -> Color {
        guard isAnswered else { return .primary }
        if index == correct { return .white }
        if index == selected { return .white }
        return .secondary
    }

    private func answerLetterBackground(index: Int, selected: Int?, correct: Int, isAnswered: Bool) -> Color {
        guard isAnswered else { return .secondary.opacity(0.2) }
        if index == correct { return .safetyGreen }
        if index == selected { return .safetyRed }
        return .secondary.opacity(0.1)
    }

    private func answerBackground(index: Int, selected: Int?, correct: Int, isAnswered: Bool) -> Color {
        guard isAnswered else { return .clear }
        if index == correct { return .safetyGreen.opacity(0.1) }
        if index == selected { return .safetyRed.opacity(0.1) }
        return .clear
    }

    private func answerBorder(index: Int, selected: Int?, correct: Int, isAnswered: Bool) -> Color {
        guard isAnswered else { return .secondary.opacity(0.3) }
        if index == correct { return .safetyGreen }
        if index == selected { return .safetyRed }
        return .clear
    }
}

#Preview {
    let vm = QuizViewModel(quiz: FanucBeginnerQuiz.quiz)
    ScrollView {
        QuizQuestionView(viewModel: vm)
            .padding()
    }
}
