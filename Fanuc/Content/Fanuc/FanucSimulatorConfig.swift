import Foundation

struct FanucSimulatorConfig: SimulatorConfiguration {
    let brandName = "FANUC"
    let axisCount = 6
    let jointLabels = ["J1", "J2", "J3", "J4", "J5", "J6"]

    let jointRanges: [ClosedRange<Double>] = [
        -180.0...180.0,   // J1
        -120.0...120.0,   // J2
        -110.0...240.0,   // J3
        -200.0...200.0,   // J4
        -140.0...140.0,   // J5
        -360.0...360.0    // J6
    ]

    let defaultJointValues: [Double] = [-163.1, -47.2, -56.0, 11.5, -6.7, -108.0]
    let defaultSpeedOverride = 10
    let speedIncrements = [1, 5, 10, 25, 50, 75, 100]

    func jogIncrement(forAxis axis: Int, speed: Int, frame: CoordinateFrame) -> Double {
        let baseIncrement: Double = frame == .joint ? 2.0 : 10.0
        return baseIncrement * Double(speed) / 100.0
    }
}
