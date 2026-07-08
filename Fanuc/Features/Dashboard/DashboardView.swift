import SwiftUI
import SwiftData

struct DashboardView: View {
    @Binding var selectedTab: AppTab
    @State private var viewModel = DashboardViewModel()
    @Query private var progressRecords: [UserProgress]
    @Query(sort: \QuizResult.dateTaken, order: .reverse) private var quizResults: [QuizResult]

    private let brand = FanucBrandProvider()
    @State private var safetyLesson: Lesson?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xl) {
                // Welcome header
                VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                    Text("FANUC Robot Training")
                        .font(AppTheme.Typography.largeTitle)
                    Text("Learn to operate and program FANUC robotic welders")
                        .font(AppTheme.Typography.callout)
                        .foregroundStyle(.secondary)
                }

                // Overall progress
                HStack(spacing: AppTheme.Spacing.lg) {
                    ProgressRing(
                        progress: viewModel.overallProgress(from: progressRecords),
                        lineWidth: 8,
                        color: .fanucYellow
                    )
                    .frame(width: 70, height: 70)

                    VStack(alignment: .leading, spacing: AppTheme.Spacing.xs) {
                        Text("Overall Progress")
                            .font(AppTheme.Typography.headline)
                        let totalCompleted = TrainingLevel.allCases.reduce(0) {
                            $0 + viewModel.completedLessonCount(from: progressRecords, for: $1)
                        }
                        let totalLessons = TrainingLevel.allCases.reduce(0) {
                            $0 + viewModel.totalLessonCount(for: $1)
                        }
                        Text("\(totalCompleted) of \(totalLessons) lessons completed")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: AppTheme.CornerRadius.md))
                .accessibilityElement(children: .combine)

                // Level cards
                SectionHeader("Your Progress", systemImage: "chart.bar.fill")

                ForEach(TrainingLevel.allCases) { level in
                    let bestQuiz = viewModel.bestQuizScore(from: quizResults, for: level)

                    Button {
                        selectedTab = .learn
                    } label: {
                        ProgressCardView(
                            level: level,
                            lessonsCompleted: viewModel.completedLessonCount(from: progressRecords, for: level),
                            totalLessons: viewModel.totalLessonCount(for: level),
                            bestQuizScore: bestQuiz?.score,
                            quizPassed: bestQuiz?.passed ?? false
                        )
                    }
                    .buttonStyle(.plain)
                }

                // Quick actions
                SectionHeader("Quick Start", systemImage: "bolt.fill")

                LazyVGrid(columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ], spacing: AppTheme.Spacing.md) {
                    Button { selectedTab = .learn } label: {
                        QuickActionCard(
                            title: "Continue Learning",
                            systemImage: "book.fill",
                            color: .blue,
                            description: "Pick up where you left off"
                        )
                    }
                    .buttonStyle(.plain)

                    Button { selectedTab = .simulator } label: {
                        QuickActionCard(
                            title: "Teach Pendant",
                            systemImage: "gamecontroller.fill",
                            color: .fanucYellow,
                            description: "Practice with the simulator"
                        )
                    }
                    .buttonStyle(.plain)

                    Button { selectedTab = .learn } label: {
                        QuickActionCard(
                            title: "Take a Quiz",
                            systemImage: "checkmark.circle.fill",
                            color: .green,
                            description: "Test your knowledge"
                        )
                    }
                    .buttonStyle(.plain)

                    Button {
                        if let lesson = brand.lessons(for: .beginner).first {
                            safetyLesson = lesson
                        }
                    } label: {
                        QuickActionCard(
                            title: "Safety Review",
                            systemImage: "exclamationmark.shield.fill",
                            color: .red,
                            description: "Review safety fundamentals"
                        )
                    }
                    .buttonStyle(.plain)
                }

                // Disclaimer
                VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                    Label("Training Reference Only", systemImage: "info.circle.fill")
                        .font(AppTheme.Typography.caption.bold())
                        .foregroundStyle(.orange)
                    Text("This app is for educational purposes only. Content is being verified against official FANUC documentation. Always consult official FANUC materials and your facility's procedures before operating equipment.")
                        .font(AppTheme.Typography.caption)
                        .foregroundStyle(.secondary)
                }
                .padding()
                .background(.orange.opacity(0.08), in: RoundedRectangle(cornerRadius: AppTheme.CornerRadius.md))
            }
            .padding()
        }
        .navigationTitle("Dashboard")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink {
                    SettingsView()
                } label: {
                    Image(systemName: "gearshape")
                }
            }
        }
        .navigationDestination(item: $safetyLesson) { lesson in
            LessonDetailView(lesson: lesson)
        }
    }
}

struct QuickActionCard: View {
    let title: String
    let systemImage: String
    let color: Color
    let description: String

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
            Image(systemName: systemImage)
                .font(.title2)
                .foregroundStyle(color)
            Text(title)
                .font(AppTheme.Typography.callout.bold())
            Text(description)
                .font(AppTheme.Typography.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: AppTheme.CornerRadius.md))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(title). \(description)")
    }
}

#Preview {
    NavigationStack {
        DashboardView(selectedTab: .constant(.dashboard))
    }
    .modelContainer(for: [UserProgress.self, QuizResult.self], inMemory: true)
}
