import SwiftUI
import SwiftData

struct LearnView: View {
    @State private var selectedSection: LearnSection = .lessons

    enum LearnSection: String, CaseIterable {
        case lessons = "Lessons"
        case quizzes = "Quizzes"
    }

    var body: some View {
        VStack(spacing: 0) {
            Picker("Section", selection: $selectedSection) {
                ForEach(LearnSection.allCases, id: \.self) { section in
                    Text(section.rawValue)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            .padding(.vertical, 8)

            switch selectedSection {
            case .lessons:
                LessonListContent()
            case .quizzes:
                QuizListContent()
            }
        }
        .navigationTitle("Learn")
    }
}

// Extracted lesson list body so it works without its own NavigationStack/title
struct LessonListContent: View {
    @State private var viewModel = LessonViewModel()
    @Query private var progressRecords: [UserProgress]
    @State private var searchText = ""

    private func filteredLessons(for level: TrainingLevel) -> [Lesson] {
        let lessons = viewModel.lessons(for: level)
        guard !searchText.isEmpty else { return lessons }
        return lessons.filter {
            $0.title.localizedCaseInsensitiveContains(searchText) ||
            $0.summary.localizedCaseInsensitiveContains(searchText) ||
            $0.sections.contains { section in
                section.title.localizedCaseInsensitiveContains(searchText) ||
                section.keyPoints.contains { $0.localizedCaseInsensitiveContains(searchText) }
            }
        }
    }

    var body: some View {
        List {
            ForEach(TrainingLevel.allCases) { level in
                let lessons = filteredLessons(for: level)
                if !lessons.isEmpty {
                    Section {
                        let completedIDs = viewModel.completedLessonIDs(from: progressRecords)

                        ForEach(lessons) { lesson in
                            let isAccessible = viewModel.isLessonAccessible(lesson, completedIDs: completedIDs)
                            let isCompleted = completedIDs.contains(lesson.id)

                            NavigationLink(destination: LessonDetailView(lesson: lesson)) {
                                HStack(spacing: 12) {
                                    Image(systemName: isCompleted ? "checkmark.circle.fill" : "circle")
                                        .foregroundStyle(isCompleted ? .safetyGreen : .secondary)
                                        .font(.title3)

                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(lesson.title)
                                            .font(.headline)
                                        Text(lesson.summary)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                            .lineLimit(2)
                                        HStack {
                                            Image(systemName: "clock")
                                            Text("\(lesson.estimatedMinutes) min")
                                        }
                                        .font(.caption2)
                                        .foregroundStyle(.secondary)
                                    }
                                }
                                .opacity(isAccessible ? 1.0 : 0.5)
                                .accessibilityElement(children: .combine)
                                .accessibilityLabel("\(lesson.title). \(lesson.estimatedMinutes) minutes. \(isCompleted ? "Completed" : "Not completed")")
                                .accessibilityHint(isAccessible ? "Double tap to open lesson" : "Complete previous lessons to unlock")
                            }
                            .disabled(!isAccessible)
                        }
                    } header: {
                        HStack {
                            LevelBadge(level: level)
                            Spacer()
                            let allLessons = viewModel.lessons(for: level)
                            let completedIDs = viewModel.completedLessonIDs(from: progressRecords)
                            let completed = allLessons.filter { completedIDs.contains($0.id) }.count
                            Text("\(completed)/\(allLessons.count)")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
        }
        .searchable(text: $searchText, prompt: "Search lessons")
    }
}

// Extracted quiz list body
struct QuizListContent: View {
    private let brand = FanucBrandProvider()
    @Query(sort: \QuizResult.dateTaken, order: .reverse) private var quizResults: [QuizResult]

    var body: some View {
        List {
            ForEach(TrainingLevel.allCases) { level in
                if let quiz = brand.quiz(for: level) {
                    Section {
                        let isUnlocked = isQuizUnlocked(level: level)
                        let bestResult = bestResult(for: quiz.id)

                        NavigationLink(destination: QuizView(quiz: quiz)) {
                            HStack(spacing: 14) {
                                Image(systemName: isUnlocked ? "lock.open.fill" : "lock.fill")
                                    .font(.title2)
                                    .foregroundStyle(isUnlocked ? level.color : .secondary)
                                    .frame(width: 36)

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(quiz.title)
                                        .font(.headline)
                                    Text("\(quiz.questions.count) questions \u{2022} \(Int(quiz.passingScore * 100))% to pass")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)

                                    if let best = bestResult {
                                        HStack(spacing: 8) {
                                            Label("Best: \(Int(best.score * 100))%", systemImage: "star.fill")
                                                .foregroundStyle(best.passed ? .safetyGreen : .orange)
                                            if best.passed {
                                                Image(systemName: "checkmark.seal.fill")
                                                    .foregroundStyle(.safetyGreen)
                                            }
                                        }
                                        .font(.caption.bold())
                                    }
                                }

                                Spacer()

                                if let best = bestResult {
                                    ProgressRing(
                                        progress: best.score,
                                        lineWidth: 4,
                                        color: best.passed ? .safetyGreen : .orange
                                    )
                                    .frame(width: 40, height: 40)
                                }
                            }
                            .opacity(isUnlocked ? 1.0 : 0.5)
                        }
                        .disabled(!isUnlocked)
                    } header: {
                        LevelBadge(level: level)
                    }
                }
            }
        }
    }

    private func isQuizUnlocked(level: TrainingLevel) -> Bool {
        switch level {
        case .beginner:
            return true
        case .intermediate:
            return hasPassedQuiz(id: "fanuc.beginner.quiz")
        case .advanced:
            return hasPassedQuiz(id: "fanuc.intermediate.quiz")
        }
    }

    private func hasPassedQuiz(id: String) -> Bool {
        quizResults.contains { $0.quizID == id && $0.passed }
    }

    private func bestResult(for quizID: String) -> QuizResult? {
        quizResults
            .filter { $0.quizID == quizID }
            .max { $0.score < $1.score }
    }
}

#Preview {
    NavigationStack {
        LearnView()
    }
    .modelContainer(for: [UserProgress.self, QuizResult.self], inMemory: true)
}
