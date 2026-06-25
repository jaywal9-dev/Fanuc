import Foundation
import SwiftData

@Model
final class UserProgress {
    var lessonID: String
    var brandID: String
    var isCompleted: Bool
    var lastAccessedDate: Date
    var completedDate: Date?
    var currentSectionIndex: Int

    init(lessonID: String, brandID: String) {
        self.lessonID = lessonID
        self.brandID = brandID
        self.isCompleted = false
        self.lastAccessedDate = Date()
        self.completedDate = nil
        self.currentSectionIndex = 0
    }
}
