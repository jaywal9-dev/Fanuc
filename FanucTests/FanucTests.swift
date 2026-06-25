import Testing
import Foundation
@testable import Fanuc

// MARK: - TPProgram Tests

struct TPProgramTests {
    @Test func newProgramUppercasesName() {
        let program = TPProgram(name: "test_weld")
        #expect(program.name == "TEST_WELD")
    }

    @Test func newProgramStartsEmpty() {
        let program = TPProgram(name: "P1")
        #expect(program.instructions.isEmpty)
        #expect(program.positions.isEmpty)
    }

    @Test func nextPositionIndexStartsAtOne() {
        let program = TPProgram(name: "P1")
        #expect(program.nextPositionIndex == 1)
    }

    @Test func nextPositionIndexFollowsMaxIndex() {
        var program = TPProgram(name: "P1")
        program.positions.append(TeachPosition(index: 1, jointValues: [0, 0, 0, 0, 0, 0]))
        program.positions.append(TeachPosition(index: 5, jointValues: [0, 0, 0, 0, 0, 0]))
        #expect(program.nextPositionIndex == 6)
    }

    @Test func nextLineNumberStartsAtOne() {
        let program = TPProgram(name: "P1")
        #expect(program.nextLineNumber == 1)
    }

    @Test func nextLineNumberFollowsMaxLine() {
        var program = TPProgram(name: "P1")
        program.instructions = [
            TPInstruction(lineNumber: 1, type: .blank),
            TPInstruction(lineNumber: 3, type: .blank),
        ]
        #expect(program.nextLineNumber == 4)
    }

    @Test func renumberLinesResequences() {
        var program = TPProgram(name: "P1")
        program.instructions = [
            TPInstruction(lineNumber: 5, type: .blank),
            TPInstruction(lineNumber: 10, type: .blank),
            TPInstruction(lineNumber: 15, type: .blank),
        ]
        program.renumberLines()
        #expect(program.instructions[0].lineNumber == 1)
        #expect(program.instructions[1].lineNumber == 2)
        #expect(program.instructions[2].lineNumber == 3)
    }

    @Test func renumberEmptyProgramIsNoOp() {
        var program = TPProgram(name: "P1")
        program.renumberLines()
        #expect(program.instructions.isEmpty)
    }

    @Test func encodesAndDecodes() throws {
        var program = TPProgram(name: "WELD1")
        program.instructions = [
            TPInstruction(lineNumber: 1, type: .jointMove(positionIndex: 1, speedPercent: 50, termination: .fine)),
            TPInstruction(lineNumber: 2, type: .arcStart(scheduleIndex: 1)),
            TPInstruction(lineNumber: 3, type: .linearMove(positionIndex: 2, speedMmSec: 100, termination: .cnt)),
            TPInstruction(lineNumber: 4, type: .arcEnd(scheduleIndex: 1)),
        ]
        program.positions = [
            TeachPosition(index: 1, jointValues: [10, 20, 30, 40, 50, 60]),
            TeachPosition(index: 2, jointValues: [15, 25, 35, 45, 55, 65]),
        ]

        let data = try JSONEncoder().encode(program)
        let decoded = try JSONDecoder().decode(TPProgram.self, from: data)

        #expect(decoded.id == program.id)
        #expect(decoded.name == "WELD1")
        #expect(decoded.instructions.count == 4)
        #expect(decoded.positions.count == 2)
        #expect(decoded.positions[0].jointValues == [10, 20, 30, 40, 50, 60])
    }
}

// MARK: - TPInstruction Display Text Tests

struct TPInstructionDisplayTests {
    @Test func jointMove() {
        let inst = TPInstruction(lineNumber: 1, type: .jointMove(positionIndex: 1, speedPercent: 50, termination: .fine))
        #expect(inst.displayText == "1:  J P[1] 50% FINE")
    }

    @Test func linearMove() {
        let inst = TPInstruction(lineNumber: 2, type: .linearMove(positionIndex: 3, speedMmSec: 200, termination: .cnt))
        #expect(inst.displayText == "2:  L P[3] 200mm/sec CNT")
    }

    @Test func circularMove() {
        let inst = TPInstruction(lineNumber: 3, type: .circularMove(viaPositionIndex: 1, endPositionIndex: 2, speedMmSec: 150, termination: .fine))
        #expect(inst.displayText == "3:  C P[1] P[2] 150mm/sec FINE")
    }

    @Test func arcStart() {
        let inst = TPInstruction(lineNumber: 4, type: .arcStart(scheduleIndex: 1))
        #expect(inst.displayText == "4:  Arc Start[1]")
    }

    @Test func arcEnd() {
        let inst = TPInstruction(lineNumber: 5, type: .arcEnd(scheduleIndex: 2))
        #expect(inst.displayText == "5:  Arc End[2]")
    }

    @Test func label() {
        let inst = TPInstruction(lineNumber: 6, type: .label(index: 1))
        #expect(inst.displayText == "6:  LBL[1]")
    }

    @Test func jumpToLabel() {
        let inst = TPInstruction(lineNumber: 7, type: .jumpToLabel(index: 3))
        #expect(inst.displayText == "7:  JMP LBL[3]")
    }

    @Test func callProgram() {
        let inst = TPInstruction(lineNumber: 8, type: .callProgram(programName: "WELD1"))
        #expect(inst.displayText == "8:  CALL WELD1")
    }

    @Test func waitTime() {
        let inst = TPInstruction(lineNumber: 9, type: .waitTime(seconds: 2.5))
        #expect(inst.displayText == "9:  WAIT 2.5(sec)")
    }

    @Test func blank() {
        let inst = TPInstruction(lineNumber: 10, type: .blank)
        #expect(inst.displayText == "10:")
    }
}

// MARK: - QuizViewModel Tests

struct QuizViewModelTests {
    private func makeQuiz(passingScore: Double = 0.7) -> Quiz {
        Quiz(
            id: "test-quiz",
            title: "Test Quiz",
            level: .beginner,
            brandID: "fanuc",
            passingScore: passingScore,
            questions: [
                QuizQuestion(id: "q1", questionText: "What is 1+1?", answers: ["1", "2", "3", "4"], correctAnswerIndex: 1, explanation: "Basic math", imageName: nil),
                QuizQuestion(id: "q2", questionText: "What color is FANUC?", answers: ["Red", "Blue", "Yellow", "Green"], correctAnswerIndex: 2, explanation: "FANUC yellow", imageName: nil),
                QuizQuestion(id: "q3", questionText: "How many axes?", answers: ["4", "5", "6", "7"], correctAnswerIndex: 2, explanation: "6-axis robot", imageName: nil),
            ]
        )
    }

    @Test func initialState() {
        let vm = QuizViewModel(quiz: makeQuiz())
        #expect(vm.currentQuestionIndex == 0)
        #expect(vm.selectedAnswers.count == 3)
        #expect(vm.selectedAnswers.allSatisfy { $0 == nil })
        #expect(!vm.showExplanation)
        #expect(!vm.isFinished)
        #expect(vm.progress == 0.0)
    }

    @Test func selectAnswerSetsValueAndShowsExplanation() {
        let vm = QuizViewModel(quiz: makeQuiz())
        vm.selectAnswer(1)
        #expect(vm.selectedAnswers[0] == 1)
        #expect(vm.showExplanation)
    }

    @Test func selectAnswerIsLockedAfterFirstChoice() {
        let vm = QuizViewModel(quiz: makeQuiz())
        vm.selectAnswer(0)
        vm.selectAnswer(1)
        #expect(vm.selectedAnswers[0] == 0)
    }

    @Test func navigationForward() {
        let vm = QuizViewModel(quiz: makeQuiz())
        #expect(vm.canGoNext)
        vm.nextQuestion()
        #expect(vm.currentQuestionIndex == 1)
    }

    @Test func navigationBackward() {
        let vm = QuizViewModel(quiz: makeQuiz())
        #expect(!vm.canGoPrevious)
        vm.nextQuestion()
        #expect(vm.canGoPrevious)
        vm.previousQuestion()
        #expect(vm.currentQuestionIndex == 0)
    }

    @Test func cannotNavigatePastEnd() {
        let vm = QuizViewModel(quiz: makeQuiz())
        vm.nextQuestion()
        vm.nextQuestion()
        #expect(!vm.canGoNext)
        vm.nextQuestion()
        #expect(vm.currentQuestionIndex == 2)
    }

    @Test func cannotNavigateBeforeStart() {
        let vm = QuizViewModel(quiz: makeQuiz())
        vm.previousQuestion()
        #expect(vm.currentQuestionIndex == 0)
    }

    @Test func perfectScore() {
        let vm = QuizViewModel(quiz: makeQuiz())
        vm.selectAnswer(1)
        vm.nextQuestion()
        vm.selectAnswer(2)
        vm.nextQuestion()
        vm.selectAnswer(2)

        #expect(vm.correctCount == 3)
        #expect(vm.score == 1.0)
        #expect(vm.passed)
    }

    @Test func zeroScore() {
        let vm = QuizViewModel(quiz: makeQuiz())
        vm.selectAnswer(0)
        vm.nextQuestion()
        vm.selectAnswer(0)
        vm.nextQuestion()
        vm.selectAnswer(0)

        #expect(vm.correctCount == 0)
        #expect(vm.score == 0.0)
        #expect(!vm.passed)
    }

    @Test func partialScoreBelowPassing() {
        let vm = QuizViewModel(quiz: makeQuiz())
        vm.selectAnswer(1) // correct
        vm.nextQuestion()
        vm.selectAnswer(0) // wrong
        vm.nextQuestion()
        vm.selectAnswer(2) // correct

        #expect(vm.correctCount == 2)
        #expect(!vm.passed) // 2/3 ≈ 0.667 < 0.7
    }

    @Test func progressTracking() {
        let vm = QuizViewModel(quiz: makeQuiz())
        #expect(vm.progress == 0.0)

        vm.selectAnswer(1)
        #expect(vm.progress > 0.33 && vm.progress < 0.34)

        vm.nextQuestion()
        vm.selectAnswer(2)
        #expect(vm.progress > 0.66 && vm.progress < 0.67)

        vm.nextQuestion()
        vm.selectAnswer(2)
        #expect(vm.progress == 1.0)
    }

    @Test func isCurrentQuestionAnswered() {
        let vm = QuizViewModel(quiz: makeQuiz())
        #expect(!vm.isCurrentQuestionAnswered)
        vm.selectAnswer(0)
        #expect(vm.isCurrentQuestionAnswered)
    }

    @Test func navigationRestoresExplanationState() {
        let vm = QuizViewModel(quiz: makeQuiz())
        vm.selectAnswer(1)
        #expect(vm.showExplanation)

        vm.nextQuestion()
        #expect(!vm.showExplanation)

        vm.previousQuestion()
        #expect(vm.showExplanation)
    }
}

// MARK: - WeldSchedule Tests

struct WeldScheduleTests {
    @Test func defaultScheduleHasReasonableValues() {
        let schedule = WeldSchedule.defaultSchedule
        #expect(schedule.scheduleNumber == 1)
        #expect(schedule.weldVoltage > 0)
        #expect(schedule.weldWireFeedSpeed > 0)
        #expect(schedule.gasPreFlowTime > 0)
        #expect(schedule.gasPostFlowTime > 0)
    }

    @Test func encodesAndDecodes() throws {
        let schedule = WeldSchedule(scheduleNumber: 5, name: "Custom")
        let data = try JSONEncoder().encode(schedule)
        let decoded = try JSONDecoder().decode(WeldSchedule.self, from: data)
        #expect(decoded.id == schedule.id)
        #expect(decoded.scheduleNumber == 5)
        #expect(decoded.name == "Custom")
    }

    @Test func defaultNameUsesScheduleNumber() {
        let schedule = WeldSchedule(scheduleNumber: 3)
        #expect(schedule.name == "Schedule 3")
    }

    @Test func customNameOverridesDefault() {
        let schedule = WeldSchedule(scheduleNumber: 3, name: "Fillet")
        #expect(schedule.name == "Fillet")
    }
}

// MARK: - SimulatorViewModel Tests

struct SimulatorViewModelTests {
    @Test func initialState() {
        let vm = SimulatorViewModel()
        #expect(vm.coordinateFrame == .joint)
        #expect(vm.speedOverride == 10)
        #expect(vm.isServoOn)
        #expect(!vm.isFaulted)
        #expect(!vm.isEStopPressed)
        #expect(vm.savedPrograms.isEmpty)
        #expect(vm.currentProgram == nil)
    }

    @Test func createProgramAddsToList() {
        let vm = SimulatorViewModel()
        vm.createProgram(name: "TEST1")
        #expect(vm.savedPrograms.count == 1)
        #expect(vm.savedPrograms[0].name == "TEST1")
        #expect(vm.currentProgram?.name == "TEST1")
        #expect(vm.displayMode == .programEditor)
    }

    @Test func createMultiplePrograms() {
        let vm = SimulatorViewModel()
        vm.createProgram(name: "A")
        vm.createProgram(name: "B")
        vm.createProgram(name: "C")
        #expect(vm.savedPrograms.count == 3)
    }

    @Test func deleteSelectedProgram() {
        let vm = SimulatorViewModel()
        vm.createProgram(name: "A")
        vm.createProgram(name: "B")
        vm.selectCursorIndex = 0
        vm.deleteSelectedProgram()
        #expect(vm.savedPrograms.count == 1)
        #expect(vm.savedPrograms[0].name == "B")
    }

    @Test func deleteLastProgramClearsCurrentProgram() {
        let vm = SimulatorViewModel()
        vm.createProgram(name: "ONLY")
        let programID = vm.currentProgram?.id
        vm.selectCursorIndex = 0
        vm.deleteSelectedProgram()
        #expect(vm.savedPrograms.isEmpty)
        if programID == vm.currentProgram?.id {
            #expect(vm.currentProgram == nil)
        }
    }

    @Test func deleteFromEmptyListIsNoOp() {
        let vm = SimulatorViewModel()
        vm.deleteSelectedProgram()
        #expect(vm.savedPrograms.isEmpty)
    }

    @Test func teachPositionRecordsCurrentJoints() {
        let vm = SimulatorViewModel()
        vm.createProgram(name: "POS_TEST")
        vm.jointValues = [10, 20, 30, 40, 50, 60, 0, 0]

        let position = vm.teachPosition()
        #expect(position != nil)
        #expect(position?.index == 1)
        #expect(position?.jointValues == [10, 20, 30, 40, 50, 60, 0, 0])
        #expect(vm.currentProgram?.positions.count == 1)
    }

    @Test func teachPositionWithNoProgram() {
        let vm = SimulatorViewModel()
        let position = vm.teachPosition()
        #expect(position == nil)
    }

    @Test func addInstructionAppendsToProgram() {
        let vm = SimulatorViewModel()
        vm.createProgram(name: "INST_TEST")
        vm.addInstruction(.jointMove(positionIndex: 1, speedPercent: 50, termination: .fine))
        vm.addInstruction(.linearMove(positionIndex: 2, speedMmSec: 100, termination: .cnt))

        #expect(vm.currentProgram?.instructions.count == 2)
        #expect(vm.currentProgram?.instructions[0].lineNumber == 1)
        #expect(vm.currentProgram?.instructions[1].lineNumber == 2)
    }

    @Test func deleteInstructionRenumbersLines() {
        let vm = SimulatorViewModel()
        vm.createProgram(name: "DEL_TEST")
        vm.addInstruction(.blank)
        vm.addInstruction(.blank)
        vm.addInstruction(.blank)

        vm.deleteInstruction(at: 1)
        #expect(vm.currentProgram?.instructions.count == 2)
        #expect(vm.currentProgram?.instructions[0].lineNumber == 1)
        #expect(vm.currentProgram?.instructions[1].lineNumber == 2)
    }

    @Test func insertInstructionRenumbersLines() {
        let vm = SimulatorViewModel()
        vm.createProgram(name: "INS_TEST")
        vm.addInstruction(.blank)
        vm.addInstruction(.blank)

        vm.insertInstruction(.arcStart(scheduleIndex: 1), at: 1)
        #expect(vm.currentProgram?.instructions.count == 3)
        #expect(vm.currentProgram?.instructions[0].lineNumber == 1)
        #expect(vm.currentProgram?.instructions[1].lineNumber == 2)
        #expect(vm.currentProgram?.instructions[2].lineNumber == 3)
    }

    @Test func defaultJointValuesMatchConfig() {
        let config = FanucSimulatorConfig()
        let vm = SimulatorViewModel(config: config)
        #expect(vm.jointValues == config.defaultJointValues)
        #expect(vm.speedOverride == config.defaultSpeedOverride)
    }
}

// MARK: - TeachPosition Tests

struct TeachPositionTests {
    @Test func storesJointValues() {
        let pos = TeachPosition(index: 1, jointValues: [10, 20, 30, 40, 50, 60])
        #expect(pos.index == 1)
        #expect(pos.jointValues == [10, 20, 30, 40, 50, 60])
        #expect(pos.label == nil)
    }

    @Test func storesOptionalLabel() {
        let pos = TeachPosition(index: 2, jointValues: [0, 0, 0, 0, 0, 0], label: "Home")
        #expect(pos.label == "Home")
    }

    @Test func encodesAndDecodes() throws {
        let pos = TeachPosition(index: 3, jointValues: [1.5, 2.5, 3.5, 4.5, 5.5, 6.5], label: "Start")
        let data = try JSONEncoder().encode(pos)
        let decoded = try JSONDecoder().decode(TeachPosition.self, from: data)
        #expect(decoded.id == pos.id)
        #expect(decoded.index == 3)
        #expect(decoded.jointValues == [1.5, 2.5, 3.5, 4.5, 5.5, 6.5])
        #expect(decoded.label == "Start")
    }
}

// MARK: - CoordinateFrame Tests

struct CoordinateFrameTests {
    @Test func jointDisplayName() {
        #expect(CoordinateFrame.joint.displayName == "JOINT")
    }

    @Test func worldDisplayName() {
        #expect(CoordinateFrame.world.displayName == "WORLD")
    }

    @Test func toolDisplayName() {
        #expect(CoordinateFrame.tool.displayName == "TOOL")
    }

    @Test func jointAxisLabels() {
        #expect(CoordinateFrame.joint.axisLabels == ["J1", "J2", "J3", "J4", "J5", "J6"])
    }

    @Test func worldAxisLabels() {
        #expect(CoordinateFrame.world.axisLabels == ["X", "Y", "Z", "W", "P", "R"])
    }

    @Test func jointUnitsAreDegrees() {
        #expect(CoordinateFrame.joint.axisUnits.allSatisfy { $0 == "deg" })
    }

    @Test func worldUnitsAreMixed() {
        let units = CoordinateFrame.world.axisUnits
        #expect(units[0] == "mm")
        #expect(units[3] == "deg")
    }
}

// MARK: - InstructionType Codable Tests

struct InstructionTypeCodableTests {
    @Test func allTypesRoundTrip() throws {
        let types: [InstructionType] = [
            .jointMove(positionIndex: 1, speedPercent: 50, termination: .fine),
            .linearMove(positionIndex: 2, speedMmSec: 100, termination: .cnt),
            .circularMove(viaPositionIndex: 1, endPositionIndex: 2, speedMmSec: 150, termination: .fine),
            .arcStart(scheduleIndex: 1),
            .arcEnd(scheduleIndex: 1),
            .label(index: 1),
            .jumpToLabel(index: 2),
            .callProgram(programName: "SUB1"),
            .waitTime(seconds: 1.5),
            .blank,
        ]

        let encoder = JSONEncoder()
        let decoder = JSONDecoder()

        for original in types {
            let data = try encoder.encode(original)
            let decoded = try decoder.decode(InstructionType.self, from: data)
            #expect(decoded == original)
        }
    }
}
