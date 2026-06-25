import SwiftUI
import SwiftData
import os

private let logger = Logger(subsystem: "com.fanuc.app", category: "Quiz")

@Observable
class QuizViewModel {
    let quiz: Quiz
    var currentQuestionIndex: Int = 0
    var selectedAnswers: [Int?]
    var showExplanation: Bool = false
    var isFinished: Bool = false

    init(quiz: Quiz) {
        self.quiz = quiz
        self.selectedAnswers = Array(repeating: nil, count: quiz.questions.count)
    }

    var currentQuestion: QuizQuestion {
        quiz.questions[currentQuestionIndex]
    }

    var progress: Double {
        let answered = selectedAnswers.compactMap({ $0 }).count
        return Double(answered) / Double(quiz.questions.count)
    }

    var score: Double {
        guard !quiz.questions.isEmpty else { return 0 }
        return Double(correctCount) / Double(quiz.questions.count)
    }

    var correctCount: Int {
        zip(quiz.questions, selectedAnswers).filter { question, answer in
            answer == question.correctAnswerIndex
        }.count
    }

    var passed: Bool {
        score >= quiz.passingScore
    }

    var canGoNext: Bool {
        currentQuestionIndex < quiz.questions.count - 1
    }

    var canGoPrevious: Bool {
        currentQuestionIndex > 0
    }

    var isCurrentQuestionAnswered: Bool {
        selectedAnswers[currentQuestionIndex] != nil
    }

    func selectAnswer(_ index: Int) {
        guard selectedAnswers[currentQuestionIndex] == nil else { return }
        selectedAnswers[currentQuestionIndex] = index
        showExplanation = true
    }

    func nextQuestion() {
        guard canGoNext else { return }
        currentQuestionIndex += 1
        showExplanation = selectedAnswers[currentQuestionIndex] != nil
    }

    func previousQuestion() {
        guard canGoPrevious else { return }
        currentQuestionIndex -= 1
        showExplanation = selectedAnswers[currentQuestionIndex] != nil
    }

    func finishQuiz(modelContext: ModelContext) {
        isFinished = true
        let result = QuizResult(
            quizID: quiz.id,
            brandID: quiz.brandID,
            score: score,
            totalQuestions: quiz.questions.count,
            correctAnswers: correctCount,
            passed: passed,
            answerIndices: selectedAnswers.map { $0 ?? QuizResult.unansweredSentinel }
        )
        modelContext.insert(result)
        do {
            try modelContext.save()
        } catch {
            logger.error("Failed to save quiz result: \(error)")
        }
    }
}
