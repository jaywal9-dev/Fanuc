import Foundation

@Observable
class ProgrammingGuideViewModel {
    var searchText = ""
    var selectedCategory: GuideCategory?
    var selectedLevel: TrainingLevel?

    private let allGuides = FanucProgrammingGuides.all

    var filteredGuides: [ProgrammingGuide] {
        var results = allGuides

        if let level = selectedLevel {
            results = results.filter { $0.level == level }
        }

        if let category = selectedCategory {
            results = results.filter { $0.category == category }
        }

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
}
