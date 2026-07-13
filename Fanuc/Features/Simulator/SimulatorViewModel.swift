import SwiftUI
import SwiftData
import Foundation
import os

private let logger = Logger(subsystem: "com.fanuc.app", category: "Simulator")

@Observable
class SimulatorViewModel {
    // MARK: - Persistence
    var modelContext: ModelContext?

    // MARK: - Robot State
    var jointValues: [Double]
    var coordinateFrame: CoordinateFrame = .joint
    var speedOverride: Int
    var isServoOn: Bool = true
    var isFaulted: Bool = false

    // MARK: - Active Jog State
    var activeJogAxis: Int?
    var activeJogDirection: JogDirection?
    private var jogTimer: Timer?
    private var jogStartTime: Date?

    // MARK: - Joint Limit Warning
    var jointLimitWarning: String?
    private var limitWarningTimer: Timer?

    // MARK: - Pendant Display
    var displayMode: PendantDisplayMode = .positionDisplay
    var isShiftActive: Bool = false
    var isEStopPressed: Bool = false
    var inputBuffer: String = ""

    // MARK: - Program State
    var currentProgram: TPProgram?
    var programCursorLine: Int = 0
    var isProgramRunning: Bool = false
    var isProgramPaused: Bool = false
    var isStepMode: Bool = true
    var savedPrograms: [TPProgram] = []
    private var dirtyProgramIDs: Set<UUID> = []
    var showInstructionPicker: Bool = false
    var showProgramNameInput: Bool = false
    private var programRunTimer: Timer?
    private var motionTimer: Timer?
    private var motionTargetValues: [Double]?
    private var motionStartValues: [Double]?
    private var motionProgress: Double = 0
    var isMotionActive: Bool = false

    // MARK: - Weld State
    var weldSchedules: [WeldSchedule] = WeldSchedule.loadSaved()
    var activeWeldPhase: WeldSequencePhase = .idle
    var activeWeldFault: WeldFault? = nil
    var currentWeldVoltage: Double = 0
    var currentWeldCurrent: Double = 0
    var currentWeldWFS: Double = 0
    private var weldPhaseTimer: Timer?
    private var weldFluctuationTimer: Timer?
    var selectedWeldScheduleIndex: Int = 0

    // MARK: - Navigation State (for LCD menu/select)
    var menuCursorIndex: Int = 0
    var selectCursorIndex: Int = 0

    // MARK: - Data Registers (R[1]-R[200])
    var dataRegisters: [Double] = Array(repeating: 0.0, count: 200)
    var dataRegisterComments: [String] = {
        var comments = Array(repeating: "", count: 200)
        comments[0] = "Weld Count"
        comments[1] = "Part Counter"
        comments[2] = "Cycle Time"
        comments[3] = "Temp Offset"
        comments[4] = "Speed Factor"
        return comments
    }()
    var registerCursorIndex: Int = 0
    static let registerPageSize = 20

    // MARK: - Position Registers (PR[1]-PR[100])
    var positionRegisters: [[Double]] = Array(repeating: [0.0, 0.0, 0.0, 0.0, 0.0, 0.0], count: 100)
    var positionRegisterComments: [String] = {
        var comments = Array(repeating: "", count: 100)
        comments[0] = "Home Pos"
        comments[1] = "Safe Pos"
        comments[2] = "Approach"
        comments[3] = "Weld Start"
        comments[4] = "Weld End"
        return comments
    }()
    var prCursorIndex: Int = 0
    var prAxisCursorIndex: Int = 0
    var isPREditing: Bool = false

    // MARK: - I/O State
    var digitalInputs: [Bool] = Array(repeating: false, count: 8)
    var digitalOutputs: [Bool] = Array(repeating: false, count: 8)
    var robotInputs: [Bool] = Array(repeating: false, count: 4)
    var robotOutputs: [Bool] = Array(repeating: false, count: 4)
    var diComments: [String] = ["Arc OK", "Wire Stuck", "Gas Flow", "Clamp 1", "Clamp 2", "Part Detect", "Door Closed", "Start PB"]
    var doComments: [String] = ["Gas Valve", "Wire Feed", "Weld Enable", "Clamp Sol", "Light 1", "Light 2", "Buzzer", "Spare"]
    var ioCursorIndex: Int = 0
    var ioSectionIndex: Int = 0  // 0=DI, 1=DO, 2=RI, 3=RO

    // MARK: - Data Type Select
    var dataTypeCursorIndex: Int = 0
    static let dataTypeItems = ["Registers (R[])", "Position Registers (PR[])", "I/O", "Weld Schedules"]

    // MARK: - FCTN Menu
    var fctnCursorIndex: Int = 0
    static let fctnMenuItems = ["ABORT (ALL)", "ABORT PROGRAM", "CHANGE GROUP", "UNSIM ALL I/O", "CLEAR REGISTERS"]

    // MARK: - Pendant Style
    var useClassicPendant: Bool = false

    // MARK: - Classic Pendant State
    var isWeldEnabled: Bool = true
    var isGasPurging: Bool = false
    var isOTFActive: Bool = false
    var isWireFeeding: Bool = false
    var wireDirection: JogDirection?
    private var wireTimer: Timer?
    private var gasTimer: Timer?

    // Extended axes (J7, J8 for positioners/external axes)
    var j7Value: Double = 0
    var j8Value: Double = 0
    var j7Range: ClosedRange<Double> = -9999...9999
    var j8Range: ClosedRange<Double> = -9999...9999

    // MARK: - Training Mode
    var isTrainingMode: Bool = false
    var trainingPopupTitle: String = ""
    var trainingPopupDescription: String = ""
    var showTrainingPopup: Bool = false

    func showButtonInfo(_ key: PendantButtonID) {
        guard isTrainingMode else { return }
        trainingPopupTitle = key.name
        trainingPopupDescription = key.description
        showTrainingPopup = true
    }

    // MARK: - Cleanup

    func invalidateAllTimers() {
        jogTimer?.invalidate()
        jogTimer = nil
        limitWarningTimer?.invalidate()
        limitWarningTimer = nil
        programRunTimer?.invalidate()
        programRunTimer = nil
        motionTimer?.invalidate()
        motionTimer = nil
        weldPhaseTimer?.invalidate()
        weldPhaseTimer = nil
        weldFluctuationTimer?.invalidate()
        weldFluctuationTimer = nil
        wireTimer?.invalidate()
        wireTimer = nil
        gasTimer?.invalidate()
        gasTimer = nil
    }

    deinit {
        jogTimer?.invalidate()
        limitWarningTimer?.invalidate()
        programRunTimer?.invalidate()
        motionTimer?.invalidate()
        weldPhaseTimer?.invalidate()
        weldFluctuationTimer?.invalidate()
        wireTimer?.invalidate()
        gasTimer?.invalidate()
    }

    // MARK: - Weld Schedule Editing (LCD)
    var weldScheduleFieldIndex: Int = 0
    static let weldScheduleFieldCount = 14

    var weldScheduleFieldLabels: [String] {
        ["Name", "Wire Feed Spd", "Voltage", "Travel Speed",
         "Start WFS", "Start Voltage", "Start Time", "Gas Pre-Flow",
         "Crater WFS", "Crater Voltage", "Crater Time", "Burnback",
         "Gas Post-Flow", "Gas Flow Rate"]
    }

    func currentWeldScheduleFieldValue() -> String {
        guard selectedWeldScheduleIndex < weldSchedules.count else { return "" }
        let s = weldSchedules[selectedWeldScheduleIndex]
        switch weldScheduleFieldIndex {
        case 0: return s.name
        case 1: return String(format: "%.0f", s.weldWireFeedSpeed)
        case 2: return String(format: "%.1f", s.weldVoltage)
        case 3: return String(format: "%.0f", s.travelSpeed)
        case 4: return String(format: "%.0f", s.startWireFeedSpeed)
        case 5: return String(format: "%.1f", s.startVoltage)
        case 6: return String(format: "%.2f", s.startTime)
        case 7: return String(format: "%.2f", s.gasPreFlowTime)
        case 8: return String(format: "%.0f", s.craterFillWFS)
        case 9: return String(format: "%.1f", s.craterFillVoltage)
        case 10: return String(format: "%.2f", s.craterFillTime)
        case 11: return String(format: "%.2f", s.burnbackTime)
        case 12: return String(format: "%.2f", s.gasPostFlowTime)
        case 13: return String(format: "%.0f", s.gasFlowRate)
        default: return ""
        }
    }

    func applyInputToWeldScheduleField() {
        guard selectedWeldScheduleIndex < weldSchedules.count,
              !inputBuffer.isEmpty,
              let value = Double(inputBuffer) else {
            inputBuffer = ""
            return
        }
        switch weldScheduleFieldIndex {
        case 1: weldSchedules[selectedWeldScheduleIndex].weldWireFeedSpeed = max(50, min(800, value))
        case 2: weldSchedules[selectedWeldScheduleIndex].weldVoltage = max(14, min(40, value))
        case 3: weldSchedules[selectedWeldScheduleIndex].travelSpeed = max(5, min(200, value))
        case 4: weldSchedules[selectedWeldScheduleIndex].startWireFeedSpeed = max(50, min(600, value))
        case 5: weldSchedules[selectedWeldScheduleIndex].startVoltage = max(14, min(35, value))
        case 6: weldSchedules[selectedWeldScheduleIndex].startTime = max(0.1, min(3.0, value))
        case 7: weldSchedules[selectedWeldScheduleIndex].gasPreFlowTime = max(0.1, min(2.0, value))
        case 8: weldSchedules[selectedWeldScheduleIndex].craterFillWFS = max(50, min(500, value))
        case 9: weldSchedules[selectedWeldScheduleIndex].craterFillVoltage = max(14, min(35, value))
        case 10: weldSchedules[selectedWeldScheduleIndex].craterFillTime = max(0.1, min(3.0, value))
        case 11: weldSchedules[selectedWeldScheduleIndex].burnbackTime = max(0.01, min(0.5, value))
        case 12: weldSchedules[selectedWeldScheduleIndex].gasPostFlowTime = max(0.1, min(3.0, value))
        case 13: weldSchedules[selectedWeldScheduleIndex].gasFlowRate = max(15, min(60, value))
        default: break
        }
        inputBuffer = ""
        WeldSchedule.save(weldSchedules)
    }

    // Configuration
    let config: SimulatorConfiguration

    enum JogDirection {
        case positive
        case negative
    }

    init(config: SimulatorConfiguration = FanucSimulatorConfig()) {
        self.config = config
        self.jointValues = config.defaultJointValues
        self.speedOverride = config.defaultSpeedOverride
    }

    // MARK: - Display Properties

    var displayLabels: [String] {
        coordinateFrame.axisLabels
    }

    var displayValues: [Double] {
        switch coordinateFrame {
        case .joint:
            return jointValues
        case .world, .tool:
            return approximateWorldValues
        }
    }

    var displayUnits: [String] {
        coordinateFrame.axisUnits
    }

    private var approximateWorldValues: [Double] {
        let pos = forwardKinematics()
        return [
            (pos.x * 100).rounded() / 100,
            (pos.y * 100).rounded() / 100,
            (pos.z * 100).rounded() / 100,
            (jointValues[3] * 100).rounded() / 100,
            (jointValues[4] * 100).rounded() / 100,
            (jointValues[5] * 100).rounded() / 100
        ]
    }

    // MARK: - Kinematics (World Coordinate Jogging)

    /// Arm link lengths and base height in millimeters, matching the SceneKit geometry.
    /// Link1 = J2-to-J3 (lower arm), Link2 = J3-to-J6 (upper arm + wrist).
    private static let armLink1: Double = 420.0
    private static let armLink2: Double = 450.0
    private static let armBaseHeight: Double = 460.0

    /// Compute the tool-tip position in World coordinates from current joint angles.
    /// The arm is built vertically in SceneKit; J2/J3 rotate around X.
    /// World X = forward (J1=0 direction), Y = lateral, Z = up.
    private func forwardKinematics() -> (x: Double, y: Double, z: Double) {
        let j1 = jointValues[0] * .pi / 180
        let j2 = jointValues[1] * .pi / 180
        let j3 = jointValues[2] * .pi / 180

        // Arm starts vertical. sin(J2) gives horizontal reach, cos(J2) gives height.
        let reach = Self.armLink1 * sin(j2) + Self.armLink2 * sin(j2 + j3)
        let height = Self.armLink1 * cos(j2) + Self.armLink2 * cos(j2 + j3)

        return (
            reach * cos(j1),
            reach * sin(j1),
            Self.armBaseHeight + height
        )
    }

    /// Solve inverse kinematics for a desired World position, returning joint angles
    /// (J1, J2, J3) in degrees, or nil if the position is unreachable.
    /// Tries both elbow configurations and picks the best one within joint limits.
    private func inverseKinematics(x: Double, y: Double, z: Double) -> (j1: Double, j2: Double, j3: Double)? {
        let a1 = Self.armLink1
        let a2 = Self.armLink2

        let r = sqrt(x * x + y * y)
        let vertical = z - Self.armBaseHeight
        let d2 = r * r + vertical * vertical
        let dist = sqrt(d2)

        // Workspace boundary check
        let maxReach = a1 + a2
        let minReach = abs(a1 - a2)
        guard dist >= max(1.0, minReach + 1.0), dist <= maxReach - 1.0 else { return nil }

        // J1 and signed reach — the arm can reach "behind" the J1 direction,
        // producing a negative signed reach. We pick the J1 closest to current.
        var j1: Double
        var signedReach: Double

        if r < 1.0 {
            j1 = jointValues[0]
            signedReach = 0
        } else {
            let j1Candidate = atan2(y, x) * 180.0 / .pi
            let j1Flipped = j1Candidate + (j1Candidate >= 0 ? -180.0 : 180.0)

            let diffCandidate = abs(angleDifference(j1Candidate, jointValues[0]))
            let diffFlipped = abs(angleDifference(j1Flipped, jointValues[0]))

            if diffCandidate <= diffFlipped {
                j1 = j1Candidate
                signedReach = r
            } else {
                j1 = j1Flipped
                signedReach = -r
            }

            // Prevent discontinuity at ±180°
            let diff = j1 - jointValues[0]
            if diff > 180 { j1 -= 360 }
            else if diff < -180 { j1 += 360 }
        }

        // Check J1 is within limits
        let j1Range = config.jointRanges[0]
        guard j1 >= j1Range.lowerBound, j1 <= j1Range.upperBound else { return nil }

        // J3: elbow angle via law of cosines — two solutions (elbow-up / elbow-down)
        let cosJ3 = (d2 - a1 * a1 - a2 * a2) / (2 * a1 * a2)
        let clampedCos = max(-1.0, min(1.0, cosJ3))
        let sinPos = sqrt(1.0 - clampedCos * clampedCos)
        let j3Candidates = [
            atan2(sinPos, clampedCos) * 180.0 / .pi,
            atan2(-sinPos, clampedCos) * 180.0 / .pi
        ]

        // Try both elbow configurations, pick the best one within joint limits
        let j2Range = config.jointRanges[1]
        let j3Range = config.jointRanges[2]

        var bestSolution: (j1: Double, j2: Double, j3: Double)?
        var bestScore = Double.infinity

        for j3Candidate in j3Candidates {
            guard j3Candidate >= j3Range.lowerBound, j3Candidate <= j3Range.upperBound else { continue }

            let j3Rad = j3Candidate * .pi / 180
            let k1 = a1 + a2 * cos(j3Rad)
            let k2 = a2 * sin(j3Rad)
            let j2Candidate = atan2(signedReach * k1 - vertical * k2,
                                     signedReach * k2 + vertical * k1) * 180.0 / .pi

            guard j2Candidate >= j2Range.lowerBound, j2Candidate <= j2Range.upperBound else { continue }

            // Score by closeness to current pose (prefer minimal joint movement)
            let score = abs(j3Candidate - jointValues[2]) + abs(j2Candidate - jointValues[1])
            if score < bestScore {
                bestScore = score
                bestSolution = (j1, j2Candidate, j3Candidate)
            }
        }

        return bestSolution
    }

    /// Compute the shortest angular difference between two angles in degrees.
    private func angleDifference(_ a: Double, _ b: Double) -> Double {
        var diff = a - b
        while diff > 180 { diff -= 360 }
        while diff < -180 { diff += 360 }
        return diff
    }

    // MARK: - Function Key Labels (context-sensitive)

    var functionKeyLabels: [String] {
        switch displayMode {
        case .programEditor:
            return ["POINT", "TOUCHUP", "RUN", "DELETE", "BACK"]
        case .programRunning:
            return ["", "", "", "PAUSE", "STOP"]
        case .selectScreen:
            return ["", "CREATE", "RUN", "DELETE", ""]
        case .weldScheduleEditor:
            return ["PREV", "NEXT", "", "", "DONE"]
        case .menuScreen:
            return ["", "", "", "", ""]
        case .alarmScreen:
            return ["", "", "", "", "RESET"]
        case .positionDisplay:
            return ["", "", "", "", ""]
        case .dataTypeSelect:
            return ["", "", "", "", ""]
        case .dataRegisterScreen:
            return ["CLEAR", "", "", "", "DONE"]
        case .dataPositionRegisterScreen:
            return ["RECORD", "CLEAR", "", "", "DONE"]
        case .ioScreen:
            return ["ON", "OFF", "SIM", "", "DONE"]
        case .fctnMenu:
            return ["", "", "", "", ""]
        }
    }

    // MARK: - Jog Control

    func startJogging(axis: Int, direction: JogDirection) {
        guard axis < config.axisCount, isServoOn, !isFaulted, !isEStopPressed else { return }
        activeJogAxis = axis
        activeJogDirection = direction
        jogStartTime = Date()
        applyJogIncrement()

        jogTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self else { return }
            Task { @MainActor in
                self.applyJogIncrement()
            }
        }
    }

    func stopJogging() {
        jogTimer?.invalidate()
        jogTimer = nil
        activeJogAxis = nil
        activeJogDirection = nil
        jogStartTime = nil
    }

    private var jogRampFactor: Double {
        guard let start = jogStartTime else { return 1.0 }
        let elapsed = Date().timeIntervalSince(start)
        return min(1.0, 0.2 + elapsed * 1.6)
    }

    private func applyJogIncrement() {
        guard let axis = activeJogAxis, let direction = activeJogDirection else { return }
        let baseIncrement = config.jogIncrement(forAxis: axis, speed: speedOverride, frame: coordinateFrame)
        let delta = (direction == .positive ? baseIncrement : -baseIncrement) * jogRampFactor

        switch coordinateFrame {
        case .joint, .tool:
            applyJointJog(axis: axis, delta: delta)
        case .world:
            applyWorldJog(axis: axis, delta: delta)
        }
    }

    /// Joint-space jog: directly modify a single joint angle with limit clamping.
    private func applyJointJog(axis: Int, delta: Double) {
        let newValue = jointValues[axis] + delta
        let range = config.jointRanges[axis]
        let clamped = min(max(newValue, range.lowerBound), range.upperBound)

        if clamped != newValue {
            showJointLimitWarning(axis: axis, limit: clamped == range.lowerBound ? range.lowerBound : range.upperBound)
        }

        jointValues[axis] = clamped
    }

    /// World-space jog: move the tool tip in a straight line along the selected Cartesian axis.
    private func applyWorldJog(axis: Int, delta: Double) {
        // W, P, R (axes 3–5) directly jog the corresponding wrist joints
        if axis >= 3 {
            applyJointJog(axis: axis, delta: delta)
            return
        }

        // Compute desired Cartesian position
        let pos = forwardKinematics()
        var tx = pos.x, ty = pos.y, tz = pos.z
        switch axis {
        case 0: tx += delta  // X
        case 1: ty += delta  // Y
        case 2: tz += delta  // Z
        default: break
        }

        // Solve inverse kinematics (IK already checks joint limits internally)
        guard let ik = inverseKinematics(x: tx, y: ty, z: tz) else {
            showWorkspaceLimitWarning()
            return
        }

        // Apply the new joint angles
        jointValues[0] = ik.j1
        jointValues[1] = ik.j2
        jointValues[2] = ik.j3
    }

    private func showJointLimitWarning(axis: Int, limit: Double) {
        let label = config.jointLabels[axis]
        jointLimitWarning = "\(label) at limit (\(String(format: "%.1f", limit))°)"
        limitWarningTimer?.invalidate()
        limitWarningTimer = Timer.scheduledTimer(withTimeInterval: 1.5, repeats: false) { [weak self] _ in
            guard let self else { return }
            Task { @MainActor in
                self.jointLimitWarning = nil
            }
        }
    }

    private func showWorkspaceLimitWarning() {
        jointLimitWarning = "Position limit reached"
        limitWarningTimer?.invalidate()
        limitWarningTimer = Timer.scheduledTimer(withTimeInterval: 1.5, repeats: false) { [weak self] _ in
            guard let self else { return }
            Task { @MainActor in
                self.jointLimitWarning = nil
            }
        }
    }

    // MARK: - Coordinate Frame

    func cycleCoordinateFrame() {
        switch coordinateFrame {
        case .joint: coordinateFrame = .world
        case .world: coordinateFrame = .tool
        case .tool: coordinateFrame = .joint
        }
    }

    // MARK: - Speed Control

    func setSpeed(_ speed: Int) {
        speedOverride = max(1, min(100, speed))
    }

    func incrementSpeed() {
        if let nextSpeed = config.speedIncrements.first(where: { $0 > speedOverride }) {
            speedOverride = nextSpeed
        }
    }

    func decrementSpeed() {
        if let prevSpeed = config.speedIncrements.last(where: { $0 < speedOverride }) {
            speedOverride = prevSpeed
        }
    }

    // MARK: - E-Stop

    func toggleEStop() {
        isEStopPressed.toggle()
        if isEStopPressed {
            invalidateAllTimers()
            activeJogAxis = nil
            activeJogDirection = nil
            jogStartTime = nil
            isProgramRunning = false
            isProgramPaused = false
            isMotionActive = false
            if displayMode == .programRunning {
                displayMode = .programEditor
            }
            activeWeldPhase = .idle
            currentWeldVoltage = 0
            currentWeldCurrent = 0
            currentWeldWFS = 0
            isWireFeeding = false
            wireDirection = nil
            isGasPurging = false
            isServoOn = false
        } else {
            isServoOn = true
        }
    }

    // MARK: - Reset

    func resetToHome() {
        stopJogging()
        jointValues = config.defaultJointValues
        isFaulted = false
    }

    func clearFault() {
        isFaulted = false
        activeWeldFault = nil
        activeWeldPhase = .idle
        if displayMode == .alarmScreen {
            displayMode = .positionDisplay
        }
    }

    // MARK: - Numeric Input

    func appendToInput(_ char: String) {
        guard inputBuffer.count < 12 else { return }
        inputBuffer.append(char)
    }

    func clearLastInput() {
        if !inputBuffer.isEmpty {
            inputBuffer.removeLast()
        }
    }

    func clearInput() {
        inputBuffer = ""
    }

    // MARK: - ITEM Key (jump to line)

    func jumpToItem() {
        guard let program = currentProgram,
              !inputBuffer.isEmpty,
              let lineNum = Int(inputBuffer) else {
            return
        }
        let targetIndex = lineNum - 1
        if targetIndex >= 0 && targetIndex < program.instructions.count {
            programCursorLine = targetIndex
        }
        inputBuffer = ""
    }

    // MARK: - SHIFT Key

    func toggleShift() {
        isShiftActive.toggle()
    }

    // MARK: - Display Mode Navigation

    func showMenu() {
        displayMode = .menuScreen
        menuCursorIndex = 0
    }

    func showSelect() {
        displayMode = .selectScreen
        selectCursorIndex = 0
    }

    func showPositionDisplay() {
        displayMode = .positionDisplay
    }

    func showProgramEditor() {
        if currentProgram != nil {
            displayMode = .programEditor
        }
    }

    func showWeldScheduleEditor() {
        displayMode = .weldScheduleEditor
        weldScheduleFieldIndex = 0
        inputBuffer = ""
    }

    func showAlarms() {
        displayMode = .alarmScreen
    }

    func showDataTypeSelect() {
        displayMode = .dataTypeSelect
        dataTypeCursorIndex = 0
    }

    func showFctnMenu() {
        displayMode = .fctnMenu
        fctnCursorIndex = 0
    }

    func showIOScreen() {
        displayMode = .ioScreen
        ioCursorIndex = 0
        ioSectionIndex = 0
    }

    // MARK: - Navigation (arrow keys)

    func navigateUp() {
        switch displayMode {
        case .programEditor:
            if programCursorLine > 0 {
                programCursorLine -= 1
            }
        case .menuScreen:
            menuCursorIndex = max(0, menuCursorIndex - 1)
        case .selectScreen:
            selectCursorIndex = max(0, selectCursorIndex - 1)
        case .weldScheduleEditor:
            weldScheduleFieldIndex = max(0, weldScheduleFieldIndex - 1)
            inputBuffer = ""
        case .dataTypeSelect:
            dataTypeCursorIndex = max(0, dataTypeCursorIndex - 1)
        case .dataRegisterScreen:
            registerCursorIndex = max(0, registerCursorIndex - 1)
            inputBuffer = ""
        case .dataPositionRegisterScreen:
            if isPREditing {
                prAxisCursorIndex = max(0, prAxisCursorIndex - 1)
                inputBuffer = ""
            } else {
                prCursorIndex = max(0, prCursorIndex - 1)
            }
        case .ioScreen:
            ioCursorIndex = max(0, ioCursorIndex - 1)
        case .fctnMenu:
            fctnCursorIndex = max(0, fctnCursorIndex - 1)
        default:
            break
        }
    }

    func navigateDown() {
        switch displayMode {
        case .programEditor:
            if let program = currentProgram, programCursorLine < program.instructions.count - 1 {
                programCursorLine += 1
            }
        case .menuScreen:
            menuCursorIndex = min(5, menuCursorIndex + 1) // 6 menu items now
        case .selectScreen:
            selectCursorIndex = min(max(0, savedPrograms.count - 1), selectCursorIndex + 1)
        case .weldScheduleEditor:
            weldScheduleFieldIndex = min(Self.weldScheduleFieldCount - 1, weldScheduleFieldIndex + 1)
            inputBuffer = ""
        case .dataTypeSelect:
            dataTypeCursorIndex = min(Self.dataTypeItems.count - 1, dataTypeCursorIndex + 1)
        case .dataRegisterScreen:
            registerCursorIndex = min(dataRegisters.count - 1, registerCursorIndex + 1)
            inputBuffer = ""
        case .dataPositionRegisterScreen:
            if isPREditing {
                prAxisCursorIndex = min(5, prAxisCursorIndex + 1)
                inputBuffer = ""
            } else {
                prCursorIndex = min(positionRegisters.count - 1, prCursorIndex + 1)
            }
        case .ioScreen:
            let maxIndex: Int
            switch ioSectionIndex {
            case 0: maxIndex = digitalInputs.count - 1
            case 1: maxIndex = digitalOutputs.count - 1
            case 2: maxIndex = robotInputs.count - 1
            case 3: maxIndex = robotOutputs.count - 1
            default: maxIndex = 0
            }
            ioCursorIndex = min(maxIndex, ioCursorIndex + 1)
        case .fctnMenu:
            fctnCursorIndex = min(Self.fctnMenuItems.count - 1, fctnCursorIndex + 1)
        default:
            break
        }
    }

    func navigateLeft() {
        switch displayMode {
        case .ioScreen:
            ioSectionIndex = max(0, ioSectionIndex - 1)
            ioCursorIndex = 0
        default:
            break
        }
    }

    func navigateRight() {
        switch displayMode {
        case .ioScreen:
            ioSectionIndex = min(3, ioSectionIndex + 1)
            ioCursorIndex = 0
        default:
            break
        }
    }

    // MARK: - Menu Selection

    func selectMenuItem() {
        switch displayMode {
        case .menuScreen:
            switch menuCursorIndex {
            case 0: displayMode = .positionDisplay    // STATUS
            case 1: displayMode = .selectScreen       // PROGRAM
            case 2: displayMode = .dataTypeSelect     // DATA
            case 3: displayMode = .weldScheduleEditor // WELD SETUP
            case 4: displayMode = .ioScreen           // I/O
            case 5: displayMode = .alarmScreen        // ALARMS
            default: break
            }
        case .selectScreen:
            if !savedPrograms.isEmpty && selectCursorIndex < savedPrograms.count {
                currentProgram = savedPrograms[selectCursorIndex]
                programCursorLine = 0
                displayMode = .programEditor
            }
        case .weldScheduleEditor:
            if !inputBuffer.isEmpty {
                applyInputToWeldScheduleField()
            }
        case .dataTypeSelect:
            switch dataTypeCursorIndex {
            case 0:
                displayMode = .dataRegisterScreen
                registerCursorIndex = 0
                inputBuffer = ""
            case 1:
                displayMode = .dataPositionRegisterScreen
                prCursorIndex = 0
                isPREditing = false
                inputBuffer = ""
            case 2:
                displayMode = .ioScreen
                ioCursorIndex = 0
                ioSectionIndex = 0
            case 3:
                showWeldScheduleEditor()
            default: break
            }
        case .dataRegisterScreen:
            if !inputBuffer.isEmpty {
                applyInputToRegister()
            }
        case .dataPositionRegisterScreen:
            if isPREditing {
                if !inputBuffer.isEmpty {
                    applyInputToPRAxis()
                }
            } else {
                isPREditing = true
                prAxisCursorIndex = 0
                inputBuffer = ""
            }
        case .ioScreen:
            // Toggle output on ENTER
            toggleSelectedIO()
        case .fctnMenu:
            executeFctnMenuItem()
        default:
            break
        }
    }

    // MARK: - Program Persistence

    func loadSavedPrograms() {
        guard let modelContext else { return }
        do {
            let descriptor = FetchDescriptor<SavedProgram>(
                sortBy: [SortDescriptor(\.modifiedDate, order: .reverse)]
            )
            let records = try modelContext.fetch(descriptor)
            savedPrograms = records.compactMap { record in
                do {
                    return try record.decodeProgram()
                } catch {
                    logger.error("Failed to decode program '\(record.name)': \(error)")
                    return nil
                }
            }
            syncDirtyPrograms()

            // Preload or update sample programs
            let savedVersion = UserDefaults.standard.integer(forKey: "sampleProgramsVersion")
            if savedVersion < FanucSamplePrograms.version {
                for sample in FanucSamplePrograms.allSamplePrograms {
                    if let existingIndex = savedPrograms.firstIndex(where: { $0.name == sample.name }) {
                        let old = savedPrograms.remove(at: existingIndex)
                        persistDeleteProgram(old.id)
                    }
                    savedPrograms.append(sample)
                    persistNewProgram(sample)
                }
                UserDefaults.standard.set(FanucSamplePrograms.version, forKey: "sampleProgramsVersion")
            }
        } catch {
            logger.error("Failed to fetch saved programs: \(error)")
        }
    }

    private func persistNewProgram(_ program: TPProgram) {
        guard let modelContext else { return }
        do {
            let saved = try SavedProgram(from: program)
            modelContext.insert(saved)
            try modelContext.save()
        } catch {
            logger.error("Failed to persist new program: \(error)")
        }
    }

    private func persistDeleteProgram(_ programID: UUID) {
        guard let modelContext else { return }
        do {
            let descriptor = FetchDescriptor<SavedProgram>()
            let all = try modelContext.fetch(descriptor)
            if let match = all.first(where: { $0.programID == programID }) {
                modelContext.delete(match)
                try modelContext.save()
            }
        } catch {
            logger.error("Failed to delete program from store: \(error)")
        }
    }

    @discardableResult
    private func persistUpdateProgram(_ program: TPProgram) -> Bool {
        guard let modelContext else { return false }
        do {
            let descriptor = FetchDescriptor<SavedProgram>()
            let all = try modelContext.fetch(descriptor)
            if let match = all.first(where: { $0.programID == program.id }) {
                try match.update(from: program)
                try modelContext.save()
                return true
            }
            return false
        } catch {
            logger.error("Failed to update program in store: \(error)")
            return false
        }
    }

    // MARK: - Program Management

    func createProgram(name: String) {
        var program = TPProgram(name: name)
        program.instructions = []
        currentProgram = program
        savedPrograms.append(program)
        persistNewProgram(program)
        programCursorLine = 0
        displayMode = .programEditor
    }

    func deleteSelectedProgram() {
        guard !savedPrograms.isEmpty, selectCursorIndex < savedPrograms.count else { return }
        let removed = savedPrograms.remove(at: selectCursorIndex)
        persistDeleteProgram(removed.id)
        if selectCursorIndex >= savedPrograms.count {
            selectCursorIndex = max(0, savedPrograms.count - 1)
        }
        if currentProgram != nil && !savedPrograms.contains(where: { $0.id == currentProgram?.id }) {
            currentProgram = nil
        }
    }

    // MARK: - Teach Position

    func teachPosition() -> TeachPosition? {
        guard var program = currentProgram else { return nil }
        let position = TeachPosition(
            index: program.nextPositionIndex,
            jointValues: jointValues
        )
        program.positions.append(position)
        program.modifiedDate = Date()
        currentProgram = program
        updateSavedProgram(program)
        return position
    }

    // MARK: - Instruction Management

    func addInstruction(_ type: InstructionType) {
        guard var program = currentProgram else { return }
        let lineNumber = program.nextLineNumber
        let instruction = TPInstruction(lineNumber: lineNumber, type: type)
        program.instructions.append(instruction)
        program.modifiedDate = Date()
        currentProgram = program
        updateSavedProgram(program)
        programCursorLine = program.instructions.count - 1
    }

    func insertInstruction(_ type: InstructionType, at index: Int) {
        guard var program = currentProgram else { return }
        let instruction = TPInstruction(lineNumber: 0, type: type)
        let insertIndex = min(index, program.instructions.count)
        program.instructions.insert(instruction, at: insertIndex)
        program.renumberLines()
        program.modifiedDate = Date()
        currentProgram = program
        updateSavedProgram(program)
    }

    func deleteInstruction(at index: Int) {
        guard var program = currentProgram, index < program.instructions.count else { return }
        program.instructions.remove(at: index)
        program.renumberLines()
        program.modifiedDate = Date()
        currentProgram = program
        updateSavedProgram(program)
        if programCursorLine >= program.instructions.count {
            programCursorLine = max(0, program.instructions.count - 1)
        }
    }

    private func updateSavedProgram(_ program: TPProgram) {
        guard let index = savedPrograms.firstIndex(where: { $0.id == program.id }) else { return }
        savedPrograms[index] = program
        if persistUpdateProgram(program) {
            dirtyProgramIDs.remove(program.id)
            syncDirtyPrograms()
        } else {
            dirtyProgramIDs.insert(program.id)
        }
    }

    private func syncDirtyPrograms() {
        guard !dirtyProgramIDs.isEmpty else { return }
        var synced: Set<UUID> = []
        for id in dirtyProgramIDs {
            if let program = savedPrograms.first(where: { $0.id == id }) {
                if persistUpdateProgram(program) {
                    synced.insert(id)
                }
            } else {
                synced.insert(id)
            }
        }
        dirtyProgramIDs.subtract(synced)
    }

    // MARK: - Program Execution

    func stepForward() {
        guard let program = currentProgram,
              !program.instructions.isEmpty,
              !isEStopPressed,
              isServoOn else { return }

        if programCursorLine < program.instructions.count {
            let instruction = program.instructions[programCursorLine]
            executeInstruction(instruction) {
                if self.programCursorLine < program.instructions.count - 1 {
                    self.programCursorLine += 1
                } else {
                    self.stopProgramExecution()
                }
            }
        }
    }

    func stepBackward() {
        if programCursorLine > 0 {
            programCursorLine -= 1
        }
    }

    func runProgram() {
        guard currentProgram != nil, !isEStopPressed, isServoOn, !isMotionActive else { return }
        stopJogging()
        isProgramRunning = true
        isProgramPaused = false
        displayMode = .programRunning
        programCursorLine = 0
        executeNextProgramLine()
    }

    func pauseProgram() {
        isProgramRunning = false
        isProgramPaused = true
        programRunTimer?.invalidate()
        programRunTimer = nil
    }

    func resumeProgram() {
        guard currentProgram != nil else { return }
        isProgramRunning = true
        isProgramPaused = false
        executeNextProgramLine()
    }

    func stopProgramExecution() {
        isProgramRunning = false
        isProgramPaused = false
        programRunTimer?.invalidate()
        programRunTimer = nil
        motionTimer?.invalidate()
        motionTimer = nil
        isMotionActive = false
        if displayMode == .programRunning {
            displayMode = .programEditor
        }
    }

    func resetProgram() {
        stopProgramExecution()
        programCursorLine = 0
    }

    private func executeNextProgramLine() {
        guard isProgramRunning,
              let program = currentProgram,
              programCursorLine < program.instructions.count else {
            stopProgramExecution()
            return
        }

        let instruction = program.instructions[programCursorLine]
        executeInstruction(instruction) {
            if self.programCursorLine < program.instructions.count - 1 {
                self.programCursorLine += 1
                // Small delay between lines for visual feedback
                self.programRunTimer = Timer.scheduledTimer(withTimeInterval: 0.2, repeats: false) { [weak self] _ in
                    guard let self else { return }
                    Task { @MainActor in
                        self.executeNextProgramLine()
                    }
                }
            } else {
                self.stopProgramExecution()
            }
        }
    }

    private func executeInstruction(_ instruction: TPInstruction, completion: @escaping () -> Void) {
        switch instruction.type {
        case .jointMove(let posIndex, let speed, _),
             .linearMove(let posIndex, let speed, _):
            guard let program = currentProgram,
                  let position = program.positions.first(where: { $0.index == posIndex }) else {
                completion()
                return
            }
            animateToPosition(position.jointValues, speed: speed, completion: completion)

        case .circularMove(_, let endIndex, let speed, _):
            guard let program = currentProgram,
                  let endPos = program.positions.first(where: { $0.index == endIndex }) else {
                completion()
                return
            }
            animateToPosition(endPos.jointValues, speed: speed, completion: completion)

        case .arcStart(let scheduleIndex):
            let arrayIndex = scheduleIndex - 1
            let schedule = (arrayIndex >= 0 && arrayIndex < weldSchedules.count)
                ? weldSchedules[arrayIndex]
                : WeldSchedule.defaultSchedule
            startWeldSequence(schedule: schedule, completion: completion)

        case .arcEnd(let scheduleIndex):
            let arrayIndex = scheduleIndex - 1
            let schedule = (arrayIndex >= 0 && arrayIndex < weldSchedules.count)
                ? weldSchedules[arrayIndex]
                : WeldSchedule.defaultSchedule
            endWeldSequence(schedule: schedule, completion: completion)

        case .waitTime(let seconds):
            programRunTimer = Timer.scheduledTimer(withTimeInterval: seconds, repeats: false) { [weak self] _ in
                guard let _ = self else { return }
                Task { @MainActor in
                    completion()
                }
            }

        case .label, .blank:
            completion()

        case .jumpToLabel(let index):
            if let program = currentProgram,
               let targetLine = program.instructions.firstIndex(where: {
                   if case .label(let lblIndex) = $0.type { return lblIndex == index }
                   return false
               }) {
                programCursorLine = targetLine
            }
            completion()

        case .callProgram(let name):
            // Simplified: just log the call for training purposes
            _ = name
            completion()
        }
    }

    private func animateToPosition(_ targetValues: [Double], speed: Int, completion: @escaping () -> Void) {
        motionStartValues = jointValues
        motionTargetValues = targetValues
        motionProgress = 0
        isMotionActive = true

        var duration = max(0.5, 3.0 * (1.0 - Double(speed) / 100.0))

        // Slow to ~25% speed when welding arc is active
        if activeWeldPhase == .welding {
            duration *= 4.0
        }
        let steps = Int(duration / 0.05)
        let progressIncrement = 1.0 / Double(max(1, steps))

        motionTimer = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { [weak self] _ in
            guard let self else { return }
            Task { @MainActor in
                guard let start = self.motionStartValues,
                      let target = self.motionTargetValues else {
                    self.motionTimer?.invalidate()
                    return
                }

                self.motionProgress += progressIncrement
                if self.motionProgress >= 1.0 {
                    self.jointValues = target
                    self.isMotionActive = false
                    self.motionTimer?.invalidate()
                    self.motionTimer = nil
                    completion()
                } else {
                    let t = self.motionProgress
                    let smooth = t * t * (3.0 - 2.0 * t)
                    for i in 0..<min(start.count, target.count) {
                        self.jointValues[i] = start[i] + (target[i] - start[i]) * smooth
                    }
                }
            }
        }
    }

    // MARK: - Weld Simulation

    func startWeldSequence(schedule: WeldSchedule, completion: (() -> Void)? = nil) {
        guard !isEStopPressed, isServoOn else { return }
        activeWeldPhase = .gasPreFlow

        // Gas pre-flow phase
        advanceWeldPhaseAfter(schedule.gasPreFlowTime) { [weak self] in
            self?.activeWeldPhase = .wireFeeding
            self?.currentWeldWFS = schedule.startWireFeedSpeed

            self?.advanceWeldPhaseAfter(0.5) { [weak self] in
                self?.activeWeldPhase = .arcEstablish
                self?.currentWeldVoltage = schedule.startVoltage
                self?.currentWeldCurrent = schedule.startWireFeedSpeed * 0.06

                self?.advanceWeldPhaseAfter(0.3) { [weak self] in
                    self?.activeWeldPhase = .startParameters
                    self?.currentWeldVoltage = schedule.startVoltage
                    self?.currentWeldWFS = schedule.startWireFeedSpeed

                    self?.advanceWeldPhaseAfter(schedule.startTime) { [weak self] in
                        self?.activeWeldPhase = .welding
                        self?.currentWeldVoltage = schedule.weldVoltage
                        self?.currentWeldWFS = schedule.weldWireFeedSpeed
                        self?.currentWeldCurrent = schedule.weldWireFeedSpeed * 0.06
                        self?.startWeldFluctuation()
                        completion?()
                    }
                }
            }
        }
    }

    func endWeldSequence(schedule: WeldSchedule, completion: (() -> Void)? = nil) {
        stopWeldFluctuation()
        activeWeldPhase = .craterFill
        currentWeldVoltage = schedule.craterFillVoltage
        currentWeldWFS = schedule.craterFillWFS
        currentWeldCurrent = schedule.craterFillWFS * 0.06

        advanceWeldPhaseAfter(schedule.craterFillTime) { [weak self] in
            self?.activeWeldPhase = .burnback
            self?.currentWeldWFS = 0

            self?.advanceWeldPhaseAfter(schedule.burnbackTime) { [weak self] in
                self?.activeWeldPhase = .gasPostFlow
                self?.currentWeldVoltage = 0
                self?.currentWeldCurrent = 0

                self?.advanceWeldPhaseAfter(schedule.gasPostFlowTime) { [weak self] in
                    self?.activeWeldPhase = .complete
                    self?.advanceWeldPhaseAfter(0.5) { [weak self] in
                        self?.activeWeldPhase = .idle
                        completion?()
                    }
                }
            }
        }
    }

    func stopWeldSequence() {
        weldPhaseTimer?.invalidate()
        weldPhaseTimer = nil
        stopWeldFluctuation()
        activeWeldPhase = .idle
        currentWeldVoltage = 0
        currentWeldCurrent = 0
        currentWeldWFS = 0
    }

    func simulateWeldFault(_ fault: WeldFault) {
        stopWeldFluctuation()
        activeWeldFault = fault
        activeWeldPhase = .faulted
        isFaulted = true
        currentWeldVoltage = 0
        currentWeldCurrent = 0
        currentWeldWFS = 0
        displayMode = .alarmScreen
        stopProgramExecution()
    }

    private func advanceWeldPhaseAfter(_ seconds: Double, action: @escaping () -> Void) {
        weldPhaseTimer?.invalidate()
        weldPhaseTimer = Timer.scheduledTimer(withTimeInterval: seconds, repeats: false) { [weak self] _ in
            guard let _ = self else { return }
            Task { @MainActor in
                action()
            }
        }
    }

    private func startWeldFluctuation() {
        weldFluctuationTimer = Timer.scheduledTimer(withTimeInterval: 0.2, repeats: true) { [weak self] _ in
            guard let self else { return }
            Task { @MainActor in
                guard self.activeWeldPhase == .welding else { return }
                self.currentWeldVoltage += Double.random(in: -0.3...0.3)
                self.currentWeldCurrent += Double.random(in: -3...3)
                self.currentWeldWFS += Double.random(in: -2...2)
            }
        }
    }

    private func stopWeldFluctuation() {
        weldFluctuationTimer?.invalidate()
        weldFluctuationTimer = nil
    }

    // MARK: - Function Key Actions

    func handleFunctionKey(_ index: Int) {
        switch displayMode {
        case .programEditor:
            switch index {
            case 0: // F1 - POINT (teach + add instruction)
                showInstructionPicker = true
            case 1: // F2 - TOUCHUP
                if let program = currentProgram,
                   programCursorLine < program.instructions.count {
                    // Re-teach the position referenced by current instruction
                    let instruction = program.instructions[programCursorLine]
                    touchUpPosition(for: instruction)
                }
            case 2: // F3 - RUN
                runProgram()
            case 3: // F4 - DELETE
                deleteInstruction(at: programCursorLine)
            case 4: // F5 - BACK (return to select screen)
                currentProgram = nil
                displayMode = .selectScreen
                selectCursorIndex = 0
            default: break
            }
        case .programRunning:
            switch index {
            case 3: pauseProgram()  // F4 - PAUSE
            case 4: stopProgramExecution() // F5 - STOP
            default: break
            }
        case .selectScreen:
            switch index {
            case 1: showProgramNameInput = true  // F2 - CREATE
            case 2: // F3 - RUN selected program
                if !savedPrograms.isEmpty && selectCursorIndex < savedPrograms.count {
                    currentProgram = savedPrograms[selectCursorIndex]
                    programCursorLine = 0
                    runProgram()
                }
            case 3: deleteSelectedProgram()       // F4 - DELETE
            default: break
            }
        case .weldScheduleEditor:
            switch index {
            case 0: // F1 - PREV schedule
                selectedWeldScheduleIndex = max(0, selectedWeldScheduleIndex - 1)
            case 1: // F2 - NEXT schedule
                if selectedWeldScheduleIndex < weldSchedules.count - 1 {
                    selectedWeldScheduleIndex += 1
                } else {
                    weldSchedules.append(WeldSchedule(scheduleNumber: weldSchedules.count + 1))
                    selectedWeldScheduleIndex = weldSchedules.count - 1
                }
            case 4: // F5 - DONE
                displayMode = .positionDisplay
            default: break
            }
        case .alarmScreen:
            if index == 4 { // F5 - RESET
                clearFault()
            }
        case .dataRegisterScreen:
            switch index {
            case 0: clearRegister()        // F1 - CLEAR
            case 4: displayMode = .dataTypeSelect  // F5 - DONE
            default: break
            }
        case .dataPositionRegisterScreen:
            switch index {
            case 0: recordCurrentPositionToPR()     // F1 - RECORD
            case 1: clearPositionRegister()          // F2 - CLEAR
            case 4:                                   // F5 - DONE
                if isPREditing {
                    isPREditing = false
                } else {
                    displayMode = .dataTypeSelect
                }
            default: break
            }
        case .ioScreen:
            switch index {
            case 0: forceIOOn()   // F1 - ON
            case 1: forceIOOff()  // F2 - OFF
            case 2: simulateIO(ioCursorIndex, section: ioSectionIndex)  // F3 - SIM
            case 4: displayMode = .positionDisplay  // F5 - DONE
            default: break
            }
        default:
            break
        }
    }

    // MARK: - Classic Pendant Actions

    func toggleWeldEnable() {
        isWeldEnabled.toggle()
    }

    func startWireFeed(direction: JogDirection) {
        isWireFeeding = true
        wireDirection = direction
        wireTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self else { return }
            Task { @MainActor in
                guard self.isWireFeeding else { return }
                let delta: Double = self.wireDirection == .positive ? 1.0 : -1.0
                self.currentWeldWFS = max(0, self.currentWeldWFS + delta)
            }
        }
    }

    func stopWireFeed() {
        isWireFeeding = false
        wireDirection = nil
        wireTimer?.invalidate()
        wireTimer = nil
    }

    func startGasPurge() {
        guard !isEStopPressed else { return }
        isGasPurging = true
    }

    func stopGasPurge() {
        isGasPurging = false
    }

    func toggleOTF() {
        isOTFActive.toggle()
    }

    func showStatus() {
        displayMode = .positionDisplay
    }

    func teachCurrentPosition() {
        if let _ = teachPosition() {
            // Position taught successfully
        }
    }

    func cycleDisplay() {
        switch displayMode {
        case .positionDisplay: displayMode = .programEditor
        case .programEditor: displayMode = .positionDisplay
        default: displayMode = .positionDisplay
        }
    }

    func showDiagnostics() {
        displayMode = .alarmScreen
    }

    func startJoggingExtended(axis: Int, direction: JogDirection) {
        guard isServoOn, !isFaulted, !isEStopPressed else { return }
        activeJogAxis = axis
        activeJogDirection = direction
        applyExtendedJogIncrement(axis: axis, direction: direction)

        jogTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self else { return }
            Task { @MainActor in
                guard let a = self.activeJogAxis,
                      let d = self.activeJogDirection else { return }
                self.applyExtendedJogIncrement(axis: a, direction: d)
            }
        }
    }

    private func applyExtendedJogIncrement(axis: Int, direction: JogDirection) {
        let increment = Double(speedOverride) * 0.05
        let delta = direction == .positive ? increment : -increment
        if axis == 7 {
            j7Value = min(max(j7Value + delta, j7Range.lowerBound), j7Range.upperBound)
        } else if axis == 8 {
            j8Value = min(max(j8Value + delta, j8Range.lowerBound), j8Range.upperBound)
        }
    }

    func jogExtendedAxis(axis: Int, direction: JogDirection) {
        applyExtendedJogIncrement(axis: axis, direction: direction)
    }

    // MARK: - Data Register Editing

    func applyInputToRegister() {
        guard !inputBuffer.isEmpty,
              let value = Double(inputBuffer),
              value.isFinite else {
            inputBuffer = ""
            return
        }
        let clamped = min(max(value, -999999), 999999)
        dataRegisters[registerCursorIndex] = clamped
        inputBuffer = ""
    }

    func clearRegister() {
        dataRegisters[registerCursorIndex] = 0.0
        inputBuffer = ""
    }

    // MARK: - Position Register Editing

    func applyInputToPRAxis() {
        guard !inputBuffer.isEmpty,
              let value = Double(inputBuffer),
              value.isFinite else {
            inputBuffer = ""
            return
        }
        let clamped = min(max(value, -999999), 999999)
        positionRegisters[prCursorIndex][prAxisCursorIndex] = clamped
        inputBuffer = ""
    }

    func recordCurrentPositionToPR() {
        positionRegisters[prCursorIndex] = jointValues
    }

    func clearPositionRegister() {
        positionRegisters[prCursorIndex] = [0, 0, 0, 0, 0, 0]
    }

    // MARK: - I/O Control

    func toggleSelectedIO() {
        switch ioSectionIndex {
        case 1: // DO - toggle
            digitalOutputs[ioCursorIndex].toggle()
        case 3: // RO - toggle
            robotOutputs[ioCursorIndex].toggle()
        default:
            break // DI and RI are inputs, can't toggle in normal mode
        }
    }

    func forceIOOn() {
        switch ioSectionIndex {
        case 0: digitalInputs[ioCursorIndex] = true
        case 1: digitalOutputs[ioCursorIndex] = true
        case 2: robotInputs[ioCursorIndex] = true
        case 3: robotOutputs[ioCursorIndex] = true
        default: break
        }
    }

    func forceIOOff() {
        switch ioSectionIndex {
        case 0: digitalInputs[ioCursorIndex] = false
        case 1: digitalOutputs[ioCursorIndex] = false
        case 2: robotInputs[ioCursorIndex] = false
        case 3: robotOutputs[ioCursorIndex] = false
        default: break
        }
    }

    func simulateIO(_ index: Int, section: Int) {
        // Toggle simulate (force) for the selected I/O point
        switch section {
        case 0: digitalInputs[index].toggle()
        case 1: digitalOutputs[index].toggle()
        case 2: robotInputs[index].toggle()
        case 3: robotOutputs[index].toggle()
        default: break
        }
    }

    // MARK: - FCTN Menu Actions

    func executeFctnMenuItem() {
        switch fctnCursorIndex {
        case 0: // ABORT (ALL)
            stopProgramExecution()
            stopWeldSequence()
            displayMode = .positionDisplay
        case 1: // ABORT PROGRAM
            stopProgramExecution()
            if currentProgram != nil {
                displayMode = .programEditor
            } else {
                displayMode = .positionDisplay
            }
        case 2: // CHANGE GROUP
            // Single robot system - no effect, just go back
            displayMode = .positionDisplay
        case 3: // UNSIM ALL I/O
            digitalInputs = Array(repeating: false, count: 8)
            digitalOutputs = Array(repeating: false, count: 8)
            robotInputs = Array(repeating: false, count: 4)
            robotOutputs = Array(repeating: false, count: 4)
            displayMode = .positionDisplay
        case 4: // CLEAR REGISTERS
            dataRegisters = Array(repeating: 0.0, count: 200)
            displayMode = .positionDisplay
        default:
            break
        }
    }

    private func touchUpPosition(for instruction: TPInstruction) {
        guard var program = currentProgram else { return }
        var posIndex: Int?
        switch instruction.type {
        case .jointMove(let idx, _, _), .linearMove(let idx, _, _):
            posIndex = idx
        default: return
        }
        guard let idx = posIndex,
              let posArrayIndex = program.positions.firstIndex(where: { $0.index == idx }) else { return }
        program.positions[posArrayIndex].jointValues = jointValues
        program.modifiedDate = Date()
        currentProgram = program
        updateSavedProgram(program)
    }
}


