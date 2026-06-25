import Foundation

struct FanucSimulatorConfig: SimulatorConfiguration {
    let brandName = "FANUC"
    let axisCount = 6
    let jointLabels = ["J1", "J2", "J3", "J4", "J5", "J6"]

    let jointRanges: [ClosedRange<Double>] = [
        -180.0...180.0,   // J1
        -100.0...100.0,   // J2
        -70.0...210.0,    // J3
        -190.0...190.0,   // J4
        -125.0...125.0,   // J5
        -360.0...360.0    // J6
    ]

    let defaultJointValues: [Double] = [-126, -28, -70, 4, -28, -98]
    let defaultSpeedOverride = 10
    let speedIncrements = [1, 5, 10, 25, 50, 75, 100]

    func jogIncrement(forAxis axis: Int, speed: Int, frame: CoordinateFrame) -> Double {
        let baseIncrement: Double = frame == .joint ? 2.0 : 4.0
        return baseIncrement * Double(speed) / 100.0
    }
}
