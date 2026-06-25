import Foundation

enum WeldSequencePhase: String, CaseIterable {
    case idle = "IDLE"
    case gasPreFlow = "GAS PRE-FLOW"
    case wireFeeding = "WIRE FEED"
    case arcEstablish = "ARC START"
    case startParameters = "START PARAMS"
    case welding = "WELDING"
    case craterFill = "CRATER FILL"
    case burnback = "BURNBACK"
    case gasPostFlow = "GAS POST-FLOW"
    case complete = "COMPLETE"
    case faulted = "FAULTED"
}

enum WeldFault: String, CaseIterable, Identifiable {
    case wireStick = "ARC-007: Wire stick detected"
    case arcLoss = "ARC-012: Arc lost during weld"
    case gasFault = "ARC-019: Gas flow fault"

    var id: String { rawValue }

    var resolution: String {
        switch self {
        case .wireStick:
            return "Cut wire, check tip condition, verify WFS settings, and restart."
        case .arcLoss:
            return "Check contact tip, verify voltage/WFS, ensure proper work connection."
        case .gasFault:
            return "Check gas supply, verify flow rate, inspect hose connections."
        }
    }
}
