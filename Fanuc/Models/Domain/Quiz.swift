import Foundation

struct Quiz: Identifiable {
    let id: String
    let title: String
    let level: TrainingLevel
    let brandID: String
    let passingScore: Double
    let questions: [QuizQuestion]
}
