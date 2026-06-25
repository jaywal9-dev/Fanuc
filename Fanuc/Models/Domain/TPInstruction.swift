import Foundation

struct TPInstruction: Identifiable, Codable {
    let id: UUID
    var lineNumber: Int
    var type: InstructionType
    var comment: String?

    init(lineNumber: Int, type: InstructionType, comment: String? = nil) {
        self.id = UUID()
        self.lineNumber = lineNumber
        self.type = type
        self.comment = comment
    }

    /// Formats the instruction as TP-style syntax for display
    var displayText: String {
        let prefix = "\(lineNumber):"
        switch type {
        case .jointMove(let posIndex, let speed, let termination):
            return "\(prefix)  J P[\(posIndex)] \(speed)% \(termination.rawValue)"
        case .linearMove(let posIndex, let speed, let termination):
            return "\(prefix)  L P[\(posIndex)] \(speed)mm/sec \(termination.rawValue)"
        case .circularMove(let viaIndex, let endIndex, let speed, let termination):
            return "\(prefix)  C P[\(viaIndex)] P[\(endIndex)] \(speed)mm/sec \(termination.rawValue)"
        case .arcStart(let schedule):
            return "\(prefix)  Arc Start[\(schedule)]"
        case .arcEnd(let schedule):
            return "\(prefix)  Arc End[\(schedule)]"
        case .label(let index):
            return "\(prefix)  LBL[\(index)]"
        case .jumpToLabel(let index):
            return "\(prefix)  JMP LBL[\(index)]"
        case .callProgram(let name):
            return "\(prefix)  CALL \(name)"
        case .waitTime(let seconds):
            return "\(prefix)  WAIT \(String(format: "%.1f", seconds))(sec)"
        case .blank:
            return "\(prefix)"
        }
    }
}

enum InstructionType: Codable, Equatable {
    // Motion
    case jointMove(positionIndex: Int, speedPercent: Int, termination: Termination)
    case linearMove(positionIndex: Int, speedMmSec: Int, termination: Termination)
    case circularMove(viaPositionIndex: Int, endPositionIndex: Int, speedMmSec: Int, termination: Termination)

    // Welding
    case arcStart(scheduleIndex: Int)
    case arcEnd(scheduleIndex: Int)

    // Logic
    case label(index: Int)
    case jumpToLabel(index: Int)
    case callProgram(programName: String)

    // Utility
    case waitTime(seconds: Double)
    case blank
}

enum Termination: String, Codable, CaseIterable {
    case fine = "FINE"
    case cnt = "CNT"
}
