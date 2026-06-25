import Foundation

struct FanucBrandProvider: RobotBrandProvider {
    let id = "fanuc"
    let displayName = "FANUC"
    let accentColorName = "FanucYellow"
    let logoImageName = "fanuc_logo"

    func lessons(for level: TrainingLevel) -> [Lesson] {
        switch level {
        case .beginner: FanucBeginnerLessons.all
        case .intermediate: FanucIntermediateLessons.all
        case .advanced: FanucAdvancedLessons.all
        }
    }

    func quiz(for level: TrainingLevel) -> Quiz? {
        switch level {
        case .beginner: FanucBeginnerQuiz.quiz
        case .intermediate: FanucIntermediateQuiz.quiz
        case .advanced: FanucAdvancedQuiz.quiz
        }
    }

    var simulatorConfiguration: SimulatorConfiguration {
        FanucSimulatorConfig()
    }
}
