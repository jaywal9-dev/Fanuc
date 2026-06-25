import Foundation

struct LessonSection: Identifiable {
    let id: String
    let title: String
    let bodyText: String
    let imageName: String?
    let keyPoints: [String]
    let tip: String?
}
