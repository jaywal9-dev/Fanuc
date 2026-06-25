import Foundation

protocol RobotBrandProvider: Identifiable {
    var id: String { get }
    var displayName: String { get }
    var accentColorName: String { get }
    var logoImageName: String { get }

    func lessons(for level: TrainingLevel) -> [Lesson]
    func quiz(for level: TrainingLevel) -> Quiz?
    func allLessons() -> [Lesson]
    func allQuizzes() -> [Quiz]

    var simulatorConfiguration: SimulatorConfiguration { get }
}

extension RobotBrandProvider {
    func allLessons() -> [Lesson] {
        TrainingLevel.allCases.flatMap { lessons(for: $0) }
    }

    func allQuizzes() -> [Quiz] {
        TrainingLevel.allCases.compactMap { quiz(for: $0) }
    }
}
