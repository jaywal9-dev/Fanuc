import Foundation

struct GuideSearchResult: Identifiable {
    let id: String
    let guide: ProgrammingGuide
    let step: GuideStep
    let snippet: String
}

@Observable
class ProgrammingGuideViewModel {
    var searchText = ""
    var selectedCategory: GuideCategory?
    var selectedLevel: TrainingLevel?

    private let allGuides = FanucProgrammingGuides.all

    var isSearching: Bool {
        !searchText.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var searchResults: [GuideSearchResult] {
        guard isSearching else { return [] }
        let query = searchText.lowercased()
        var results: [GuideSearchResult] = []

        for guide in filteredGuidesWithoutSearch {
            for step in guide.steps {
                let searchFields = [step.title, step.body, step.codeExample, step.warning, step.tip]
                let combined = searchFields.compactMap { $0 }.joined(separator: " ").lowercased()
                if combined.contains(query) {
                    let snippet = makeSnippet(from: combined, matching: query)
                    results.append(GuideSearchResult(
                        id: "\(guide.id).\(step.id)",
                        guide: guide,
                        step: step,
                        snippet: snippet
                    ))
                }
            }

            // Also match on guide-level fields (title, summary, tags)
            let guideFields = "\(guide.title) \(guide.summary) \(guide.tags.joined(separator: " "))".lowercased()
            if guideFields.contains(query) && !guide.steps.contains(where: { step in
                let combined = [step.title, step.body, step.codeExample, step.warning, step.tip]
                    .compactMap { $0 }.joined(separator: " ").lowercased()
                return combined.contains(query)
            }) {
                // Guide matched but no specific step did — show the first step as an entry point
                if let firstStep = guide.steps.first {
                    results.append(GuideSearchResult(
                        id: "\(guide.id).overview",
                        guide: guide,
                        step: firstStep,
                        snippet: guide.summary
                    ))
                }
            }
        }

        return results
    }

    var filteredGuides: [ProgrammingGuide] {
        var results = filteredGuidesWithoutSearch

        if !searchText.isEmpty {
            let query = searchText.lowercased()
            results = results.filter { $0.searchableText.contains(query) }
        }

        return results
    }

    var guidesGroupedByCategory: [(category: GuideCategory, guides: [ProgrammingGuide])] {
        let grouped = Dictionary(grouping: filteredGuides) { $0.category }
        return GuideCategory.allCases.compactMap { category in
            guard let guides = grouped[category], !guides.isEmpty else { return nil }
            return (category: category, guides: guides)
        }
    }

    var hasActiveFilters: Bool {
        !searchText.isEmpty || selectedCategory != nil || selectedLevel != nil
    }

    func clearFilters() {
        searchText = ""
        selectedCategory = nil
        selectedLevel = nil
    }

    // MARK: - Private

    private var filteredGuidesWithoutSearch: [ProgrammingGuide] {
        var results = allGuides

        if let level = selectedLevel {
            results = results.filter { $0.level == level }
        }

        if let category = selectedCategory {
            results = results.filter { $0.category == category }
        }

        return results
    }

    private func makeSnippet(from text: String, matching query: String, maxLength: Int = 120) -> String {
        guard let range = text.range(of: query) else {
            return String(text.prefix(maxLength)) + (text.count > maxLength ? "..." : "")
        }

        let matchStart = text.distance(from: text.startIndex, to: range.lowerBound)
        let contextStart = max(0, matchStart - 40)
        let startIndex = text.index(text.startIndex, offsetBy: contextStart)
        let endOffset = min(text.count, contextStart + maxLength)
        let endIndex = text.index(text.startIndex, offsetBy: endOffset)

        var snippet = String(text[startIndex..<endIndex])
        if contextStart > 0 { snippet = "..." + snippet }
        if endOffset < text.count { snippet += "..." }
        return snippet
    }
}
