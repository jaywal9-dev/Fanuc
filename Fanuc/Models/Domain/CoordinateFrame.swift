import Foundation

enum CoordinateFrame: String, CaseIterable, Identifiable {
    case joint
    case world
    case tool

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .joint: "JOINT"
        case .world: "WORLD"
        case .tool: "TOOL"
        }
    }

    var axisLabels: [String] {
        switch self {
        case .joint: ["J1", "J2", "J3", "J4", "J5", "J6"]
        case .world, .tool: ["X", "Y", "Z", "W", "P", "R"]
        }
    }

    var axisUnits: [String] {
        switch self {
        case .joint: ["deg", "deg", "deg", "deg", "deg", "deg"]
        case .world, .tool: ["mm", "mm", "mm", "deg", "deg", "deg"]
        }
    }
}
