import SwiftUI
import SwiftData

struct LessonListView: View {
    @State private var viewModel = LessonViewModel()
    @Query private var progressRecords: [UserProgress]

    var body: some View {
        List {
            ForEach(TrainingLevel.allCases) { level in
                Section {
                    let lessons = viewModel.lessons(for: level)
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
                        }
                        .disabled(!isAccessible)
                    }
                } header: {
                    HStack {
                        LevelBadge(level: level)
                        Spacer()
                        let lessons = viewModel.lessons(for: level)
                        let completedIDs = viewModel.completedLessonIDs(from: progressRecords)
                        let completed = lessons.filter { completedIDs.contains($0.id) }.count
                        Text("\(completed)/\(lessons.count)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .navigationTitle("Lessons")
    }
}

#Preview {
    NavigationStack {
        LessonListView()
    }
    .modelContainer(for: [UserProgress.self, QuizResult.self], inMemory: true)
}
