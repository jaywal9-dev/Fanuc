import SwiftUI

struct ProgrammingGuideListView: View {
    @State private var viewModel = ProgrammingGuideViewModel()

    var body: some View {
        List {
            if viewModel.hasActiveFilters {
                filterBar
            }

            ForEach(viewModel.guidesGroupedByCategory, id: \.category) { group in
                Section {
                    ForEach(group.guides) { guide in
                        NavigationLink(destination: ProgrammingGuideDetailView(guide: guide)) {
                            guideRow(guide)
                        }
                    }
                } header: {
                    Label(group.category.displayName, systemImage: group.category.systemImage)
                }
            }

            if viewModel.filteredGuides.isEmpty {
                ContentUnavailableView.search(text: viewModel.searchText)
            }

            Section {
                disclaimerView
            }
        }
        .navigationTitle("Programming Guide")
        .searchable(text: $viewModel.searchText, prompt: "Search guides, topics, or keywords...")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Section("Level") {
                        Button("All Levels") {
                            viewModel.selectedLevel = nil
                        }
                        ForEach(TrainingLevel.allCases) { level in
                            Button {
                                viewModel.selectedLevel = level
                            } label: {
                                HStack {
                                    Text(level.displayName)
                                    if viewModel.selectedLevel == level {
                                        Image(systemName: "checkmark")
                                    }
                                }
                            }
                        }
                    }
                    Section("Category") {
                        Button("All Categories") {
                            viewModel.selectedCategory = nil
                        }
                        ForEach(GuideCategory.allCases) { category in
                            Button {
                                viewModel.selectedCategory = category
                            } label: {
                                HStack {
                                    Label(category.displayName, systemImage: category.systemImage)
                                    if viewModel.selectedCategory == category {
                                        Image(systemName: "checkmark")
                                    }
                                }
                            }
                        }
                    }
                } label: {
                    Image(systemName: viewModel.hasActiveFilters ? "line.3.horizontal.decrease.circle.fill" : "line.3.horizontal.decrease.circle")
                }
            }
        }
    }

    private func guideRow(_ guide: ProgrammingGuide) -> some View {
        HStack(spacing: 12) {
            Image(systemName: guide.category.systemImage)
                .font(.title2)
                .foregroundStyle(guide.level.color)
                .frame(width: 36)

            VStack(alignment: .leading, spacing: 4) {
                Text(guide.title)
                    .font(.headline)
                Text(guide.summary)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                HStack(spacing: 8) {
                    LevelBadge(level: guide.level)
                    Text("\(guide.steps.count) steps")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(.vertical, 2)
    }

    private var disclaimerView: some View {
        VStack(alignment: .leading, spacing: 6) {
            Label("Training Reference Only", systemImage: "info.circle.fill")
                .font(.caption.bold())
                .foregroundStyle(.orange)
            Text("This content is for educational purposes and may not reflect the latest FANUC controller software versions. Always consult official FANUC documentation and your facility's procedures before operating equipment. Visit techtransfer.fanucamerica.com for official FANUC training resources.")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }

    @ViewBuilder
    private var filterBar: some View {
        Section {
            HStack {
                if let level = viewModel.selectedLevel {
                    filterChip(level.displayName) {
                        viewModel.selectedLevel = nil
                    }
                }
                if let category = viewModel.selectedCategory {
                    filterChip(category.displayName) {
                        viewModel.selectedCategory = nil
                    }
                }
                Spacer()
                Button("Clear All") {
                    viewModel.clearFilters()
                }
                .font(.caption)
            }
        }
    }

    private func filterChip(_ text: String, onRemove: @escaping () -> Void) -> some View {
        HStack(spacing: 4) {
            Text(text)
            Button(action: onRemove) {
                Image(systemName: "xmark.circle.fill")
            }
        }
        .font(.caption)
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(.fanucYellow.opacity(0.2), in: Capsule())
    }
}

#Preview {
    NavigationStack {
        ProgrammingGuideListView()
    }
}
