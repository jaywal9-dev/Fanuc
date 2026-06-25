import Foundation

struct Lesson: Identifiable, Hashable {
    static func == (lhs: Lesson, rhs: Lesson) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }

    let id: String
    let title: String
    let summary: String
    let level: TrainingLevel
    let brandID: String
    let sections: [LessonSection]
    let estimatedMinutes: Int
    let prerequisites: [String]
}
