import Foundation

protocol SimulatorConfiguration {
    var brandName: String { get }
    var axisCount: Int { get }
    var jointLabels: [String] { get }
    var jointRanges: [ClosedRange<Double>] { get }
    var defaultJointValues: [Double] { get }
    var defaultSpeedOverride: Int { get }
    var speedIncrements: [Int] { get }

    func jogIncrement(forAxis axis: Int, speed: Int, frame: CoordinateFrame) -> Double
}
