import Foundation

struct WeldSchedule: Identifiable, Codable {
    let id: UUID
    var scheduleNumber: Int
    var name: String

    // Main weld parameters
    var weldWireFeedSpeed: Double   // inches/min
    var weldVoltage: Double         // volts
    var travelSpeed: Double         // cm/min

    // Arc start parameters
    var startWireFeedSpeed: Double
    var startVoltage: Double
    var startTime: Double           // seconds
    var gasPreFlowTime: Double      // seconds

    // Arc end / crater fill parameters
    var craterFillWFS: Double
    var craterFillVoltage: Double
    var craterFillTime: Double      // seconds
    var burnbackTime: Double        // seconds
    var gasPostFlowTime: Double     // seconds

    // Gas
    var gasType: GasType
    var gasFlowRate: Double         // CFH

    init(scheduleNumber: Int, name: String = "") {
        self.id = UUID()
        self.scheduleNumber = scheduleNumber
        self.name = name.isEmpty ? "Schedule \(scheduleNumber)" : name
        self.weldWireFeedSpeed = 300
        self.weldVoltage = 22.0
        self.travelSpeed = 30.0
        self.startWireFeedSpeed = 200
        self.startVoltage = 19.0
        self.startTime = 0.5
        self.gasPreFlowTime = 0.3
        self.craterFillWFS = 200
        self.craterFillVoltage = 18.0
        self.craterFillTime = 0.5
        self.burnbackTime = 0.1
        self.gasPostFlowTime = 0.5
        self.gasType = .arCO2_75_25
        self.gasFlowRate = 35.0
    }

    static let defaultSchedule = WeldSchedule(scheduleNumber: 1, name: "Default")

    private static let storageKey = "savedWeldSchedules"

    static func loadSaved() -> [WeldSchedule] {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let schedules = try? JSONDecoder().decode([WeldSchedule].self, from: data),
              !schedules.isEmpty else {
            return [WeldSchedule.defaultSchedule]
        }
        return schedules
    }

    static func save(_ schedules: [WeldSchedule]) {
        if let data = try? JSONEncoder().encode(schedules) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }
}

enum GasType: String, Codable, CaseIterable {
    case arCO2_75_25 = "75% Ar / 25% CO2"
    case arCO2_90_10 = "90% Ar / 10% CO2"
    case pureArgon = "100% Argon"
    case pureCO2 = "100% CO2"
    case arO2_98_2 = "98% Ar / 2% O2"
}
