import SwiftUI
import SwiftData
import os

private let logger = Logger(subsystem: "com.fanuc.app", category: "Dashboard")

@Observable
class DashboardViewModel {
    let brand = FanucBrandProvider()

    func completedLessonCount(from progress: [UserProgress], for level: TrainingLevel) -> Int {
        let lessonIDs = Set(brand.lessons(for: level).map(\.id))
        return progress.filter { $0.isCompleted && lessonIDs.contains($0.lessonID) }.count
    }

    func totalLessonCount(for level: TrainingLevel) -> Int {
        brand.lessons(for: level).count
    }

    func levelProgress(from progress: [UserProgress], for level: TrainingLevel) -> Double {
        let total = totalLessonCount(for: level)
        guard total > 0 else { return 0 }
        return Double(completedLessonCount(from: progress, for: level)) / Double(total)
    }

    func overallProgress(from progress: [UserProgress]) -> Double {
        let totalLessons = TrainingLevel.allCases.reduce(0) { $0 + totalLessonCount(for: $1) }
        let completedLessons = TrainingLevel.allCases.reduce(0) { $0 + completedLessonCount(from: progress, for: $1) }
        guard totalLessons > 0 else { return 0 }
        return Double(completedLessons) / Double(totalLessons)
    }

    func bestQuizScore(from results: [QuizResult], for level: TrainingLevel) -> QuizResult? {
        guard let quiz = brand.quiz(for: level) else { return nil }
        return results
            .filter { $0.quizID == quiz.id }
            .max { $0.score < $1.score }
    }

    func cleanupOrphanedProgress(modelContext: ModelContext) {
        let validLessonIDs = Set(
            TrainingLevel.allCases.flatMap { brand.lessons(for: $0).map(\.id) }
        )
        do {
            let descriptor = FetchDescriptor<UserProgress>()
            let allProgress = try modelContext.fetch(descriptor)
            var removed = 0
            for record in allProgress where !validLessonIDs.contains(record.lessonID) {
                modelContext.delete(record)
                removed += 1
            }
            if removed > 0 {
                try modelContext.save()
                logger.info("Cleaned up \(removed) orphaned progress record(s)")
            }
        } catch {
            logger.error("Failed to clean up orphaned progress: \(error)")
        }
    }
}
