import Foundation
import SwiftData

@Model
final class SavedProgram {
    var programID: UUID = UUID()
    var name: String
    var programData: Data
    var createdDate: Date
    var modifiedDate: Date

    init(programID: UUID, name: String, programData: Data) {
        self.programID = programID
        self.name = name
        self.programData = programData
        self.createdDate = Date()
        self.modifiedDate = Date()
    }

    @MainActor
    convenience init(from program: TPProgram) throws {
        let data = try JSONEncoder().encode(program)
        self.init(programID: program.id, name: program.name, programData: data)
    }

    @MainActor
    func decodeProgram() throws -> TPProgram {
        try JSONDecoder().decode(TPProgram.self, from: programData)
    }

    @MainActor
    func update(from program: TPProgram) throws {
        let data = try JSONEncoder().encode(program)
        self.programData = data
        self.name = program.name
        self.modifiedDate = Date()
    }
}
