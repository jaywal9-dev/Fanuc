import SwiftUI
import SwiftData

@Observable
class LessonViewModel {
    let brand: FanucBrandProvider

    init(brand: FanucBrandProvider = FanucBrandProvider()) {
        self.brand = brand
    }

    func lessons(for level: TrainingLevel) -> [Lesson] {
        brand.lessons(for: level)
    }

    func completedLessonIDs(from progressRecords: [UserProgress]) -> Set<String> {
        Set(progressRecords.filter(\.isCompleted).map(\.lessonID))
    }

    func isLessonAccessible(_ lesson: Lesson, completedIDs: Set<String>) -> Bool {
        lesson.prerequisites.allSatisfy { completedIDs.contains($0) }
    }
}
