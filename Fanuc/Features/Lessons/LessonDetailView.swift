import SwiftUI
import SwiftData
import os

private let logger = Logger(subsystem: "com.fanuc.app", category: "LessonDetail")

struct LessonDetailView: View {
    let lesson: Lesson
    @Environment(\.modelContext) private var modelContext
    @Query private var progressRecords: [UserProgress]
    @State private var currentSectionIndex = 0

    private var progress: UserProgress? {
        progressRecords.first { $0.lessonID == lesson.id }
    }

    private var isCompleted: Bool {
        progress?.isCompleted ?? false
    }

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 32) {
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        LevelBadge(level: lesson.level)
                        Text(lesson.summary)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        HStack {
                            Image(systemName: "clock")
                            Text("\(lesson.estimatedMinutes) min")
                            Spacer()
                            if isCompleted {
                                Label("Completed", systemImage: "checkmark.seal.fill")
                                    .foregroundStyle(.safetyGreen)
                            }
                        }
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    }

                    // Progress indicator
                    ProgressView(value: Double(currentSectionIndex + 1), total: Double(lesson.sections.count))
                        .tint(.fanucYellow)
                        .accessibilityLabel("Lesson progress: section \(currentSectionIndex + 1) of \(lesson.sections.count)")

                    // Sections
                    ForEach(Array(lesson.sections.enumerated()), id: \.element.id) { index, section in
                        LessonSectionView(section: section)
                            .id(section.id)
                            .onAppear {
                                currentSectionIndex = index
                            }

                        if index < lesson.sections.count - 1 {
                            Divider()
                                .padding(.vertical, 8)
                        }
                    }

                    // Complete button
                    if !isCompleted {
                        Button {
                            markLessonComplete()
                        } label: {
                            Label("Mark as Complete", systemImage: "checkmark.circle.fill")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.safetyGreen)
                    }
                }
                .padding()
            }
            .onAppear {
                updateLastAccessed()
                if currentSectionIndex > 0, currentSectionIndex < lesson.sections.count {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                        withAnimation {
                            proxy.scrollTo(lesson.sections[currentSectionIndex].id, anchor: .top)
                        }
                    }
                }
            }
        }
        .navigationTitle(lesson.title)
        .navigationBarTitleDisplayMode(.large)
        .onDisappear {
            saveCurrentSection()
        }
    }

    private func markLessonComplete() {
        if let existing = progress {
            existing.isCompleted = true
            existing.completedDate = Date()
        } else {
            let newProgress = UserProgress(lessonID: lesson.id, brandID: lesson.brandID)
            newProgress.isCompleted = true
            newProgress.completedDate = Date()
            modelContext.insert(newProgress)
        }
        do {
            try modelContext.save()
        } catch {
            logger.error("Failed to save lesson completion: \(error)")
        }
    }

    private func updateLastAccessed() {
        if let existing = progress {
            existing.lastAccessedDate = Date()
            currentSectionIndex = existing.currentSectionIndex
        } else {
            let newProgress = UserProgress(lessonID: lesson.id, brandID: lesson.brandID)
            modelContext.insert(newProgress)
        }
        do {
            try modelContext.save()
        } catch {
            logger.error("Failed to save lesson access: \(error)")
        }
    }

    private func saveCurrentSection() {
        if let existing = progress {
            existing.currentSectionIndex = currentSectionIndex
            do {
                try modelContext.save()
            } catch {
                logger.error("Failed to save section progress: \(error)")
            }
        }
    }
}

#Preview {
    NavigationStack {
        LessonDetailView(lesson: FanucBeginnerLessons.safety)
    }
    .modelContainer(for: [UserProgress.self, QuizResult.self], inMemory: true)
}
