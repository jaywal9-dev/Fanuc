import Foundation

struct QuizQuestion: Identifiable {
    let id: String
    let questionText: String
    let answers: [String]
    let correctAnswerIndex: Int
    let explanation: String
    let imageName: String?
}
