import Foundation

struct TeachPosition: Identifiable, Codable {
    let id: UUID
    var index: Int
    var jointValues: [Double]
    var label: String?
    let taughtDate: Date

    init(index: Int, jointValues: [Double], label: String? = nil) {
        self.id = UUID()
        self.index = index
        self.jointValues = jointValues
        self.label = label
        self.taughtDate = Date()
    }
}
