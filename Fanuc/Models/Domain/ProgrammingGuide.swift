import Foundation

struct ProgrammingGuide: Identifiable, Hashable {
    static func == (lhs: ProgrammingGuide, rhs: ProgrammingGuide) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }

    let id: String
    let title: String
    let summary: String
    let level: TrainingLevel
    let category: GuideCategory
    let tags: [String]
    let steps: [GuideStep]

    var searchableText: String {
        let stepText = steps.map { "\($0.title) \($0.body)" }.joined(separator: " ")
        let tagText = tags.joined(separator: " ")
        return "\(title) \(summary) \(tagText) \(category.displayName) \(stepText)".lowercased()
    }
}

struct GuideStep: Identifiable {
    let id: String
    let stepNumber: Int
    let title: String
    let body: String
    let codeExample: String?
    let warning: String?
    let tip: String?
}

enum GuideCategory: String, CaseIterable, Identifiable {
    case gettingStarted
    case basicProgram
    case weldSetup
    case weldExecution
    case programFlow
    case troubleshooting

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .gettingStarted: "Getting Started"
        case .basicProgram: "Basic Programming"
        case .weldSetup: "Weld Setup"
        case .weldExecution: "Weld Execution"
        case .programFlow: "Program Flow & Logic"
        case .troubleshooting: "Troubleshooting"
        }
    }

    var systemImage: String {
        switch self {
        case .gettingStarted: "play.circle"
        case .basicProgram: "doc.text"
        case .weldSetup: "wrench.and.screwdriver"
        case .weldExecution: "flame"
        case .programFlow: "arrow.triangle.branch"
        case .troubleshooting: "exclamationmark.triangle"
        }
    }
}
