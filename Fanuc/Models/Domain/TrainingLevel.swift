import SwiftUI

enum TrainingLevel: String, CaseIterable, Identifiable, Codable {
    case beginner
    case intermediate
    case advanced

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .beginner: "Beginner"
        case .intermediate: "Intermediate"
        case .advanced: "Advanced"
        }
    }

    var color: Color {
        switch self {
        case .beginner: .green
        case .intermediate: .orange
        case .advanced: .red
        }
    }

    var systemImage: String {
        switch self {
        case .beginner: "1.circle.fill"
        case .intermediate: "2.circle.fill"
        case .advanced: "3.circle.fill"
        }
    }

    var description: String {
        switch self {
        case .beginner: "Robot safety, basic controls, and coordinate systems"
        case .intermediate: "Advanced jogging, TP programs, and welding basics"
        case .advanced: "Program logic, weave patterns, and arc welding"
        }
    }
}
