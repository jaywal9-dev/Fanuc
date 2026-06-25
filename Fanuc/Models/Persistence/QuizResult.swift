import Foundation
import SwiftData

@Model
final class QuizResult {
    var quizID: String
    var brandID: String
    var score: Double
    var totalQuestions: Int
    var correctAnswers: Int
    var passed: Bool
    var dateTaken: Date
    var answerIndices: [Int]

    // -1 represents an unanswered question
    static let unansweredSentinel = -1

    init(quizID: String, brandID: String, score: Double,
         totalQuestions: Int, correctAnswers: Int,
         passed: Bool, answerIndices: [Int]) {
        self.quizID = quizID
        self.brandID = brandID
        self.score = score
        self.totalQuestions = totalQuestions
        self.correctAnswers = correctAnswers
        self.passed = passed
        self.dateTaken = Date()
        self.answerIndices = answerIndices
    }

    func selectedAnswer(at index: Int) -> Int? {
        guard index >= 0, index < answerIndices.count else { return nil }
        let value = answerIndices[index]
        return value == Self.unansweredSentinel ? nil : value
    }
}
