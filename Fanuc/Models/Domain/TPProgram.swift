import Foundation

struct TPProgram: Identifiable, Codable {
    let id: UUID
    var name: String
    var instructions: [TPInstruction]
    var positions: [TeachPosition]
    let createdDate: Date
    var modifiedDate: Date

    init(name: String) {
        self.id = UUID()
        self.name = name.uppercased()
        self.instructions = []
        self.positions = []
        self.createdDate = Date()
        self.modifiedDate = Date()
    }

    /// The next available position index (P[n])
    var nextPositionIndex: Int {
        (positions.map(\.index).max() ?? 0) + 1
    }

    /// The next available line number
    var nextLineNumber: Int {
        (instructions.map(\.lineNumber).max() ?? 0) + 1
    }

    /// Renumber all instructions sequentially starting from 1
    mutating func renumberLines() {
        for i in instructions.indices {
            instructions[i].lineNumber = i + 1
        }
    }
}
