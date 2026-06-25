import SwiftUI

struct LCDWeldStatusScreen: View {
    var viewModel: SimulatorViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            // Phase indicator
            HStack {
                Text("WELD STATUS")
                    .font(.system(.caption, design: .monospaced).bold())
                    .foregroundStyle(.fanucYellow)
                Spacer()
                Text(viewModel.activeWeldPhase.rawValue)
                    .font(.system(.caption, design: .monospaced).bold())
                    .foregroundStyle(phaseColor)
            }

            Divider()
                .background(Color.lcdGreen.opacity(0.3))

            // Parameter readouts
            parameterRow(label: "Voltage", value: String(format: "%.1f V", viewModel.currentWeldVoltage))
            parameterRow(label: "Current", value: String(format: "%.0f A", viewModel.currentWeldCurrent))
            parameterRow(label: "WFS", value: String(format: "%.0f in/min", viewModel.currentWeldWFS))

            Divider()
                .background(Color.lcdGreen.opacity(0.3))

            // Gas status
            HStack {
                Circle()
                    .fill(gasFlowing ? Color.safetyGreen : Color.safetyGreen.opacity(0.15))
                    .frame(width: 8, height: 8)
                Text("GAS")
                    .font(.system(.caption2, design: .monospaced))
                    .foregroundStyle(.lcdGreen)
                Spacer()
                Text(gasFlowing ? "FLOWING" : "OFF")
                    .font(.system(.caption2, design: .monospaced))
                    .foregroundStyle(gasFlowing ? .safetyGreen : .lcdGreen.opacity(0.4))
            }

            // Arc indicator
            HStack {
                Circle()
                    .fill(arcActive ? Color.fanucYellow : Color.fanucYellow.opacity(0.15))
                    .frame(width: 8, height: 8)
                Text("ARC")
                    .font(.system(.caption2, design: .monospaced))
                    .foregroundStyle(.lcdGreen)
                Spacer()
                Text(arcActive ? "ON" : "OFF")
                    .font(.system(.caption2, design: .monospaced))
                    .foregroundStyle(arcActive ? .fanucYellow : .lcdGreen.opacity(0.4))
            }
        }
    }

    private func parameterRow(label: String, value: String) -> some View {
        HStack {
            Text(label)
                .font(.system(.caption2, design: .monospaced))
                .foregroundStyle(.lcdGreen.opacity(0.7))
                .frame(width: 70, alignment: .leading)
            Spacer()
            Text(value)
                .font(.system(.caption, design: .monospaced).bold())
                .foregroundStyle(.lcdGreen)
        }
    }

    private var phaseColor: Color {
        switch viewModel.activeWeldPhase {
        case .welding: return .safetyGreen
        case .faulted: return .safetyRed
        case .idle, .complete: return .lcdGreen.opacity(0.4)
        default: return .fanucYellow
        }
    }

    private var gasFlowing: Bool {
        switch viewModel.activeWeldPhase {
        case .gasPreFlow, .wireFeeding, .arcEstablish, .startParameters, .welding, .craterFill, .burnback, .gasPostFlow:
            return true
        default:
            return false
        }
    }

    private var arcActive: Bool {
        switch viewModel.activeWeldPhase {
        case .arcEstablish, .startParameters, .welding, .craterFill:
            return true
        default:
            return false
        }
    }
}

#Preview {
    LCDWeldStatusScreen(viewModel: SimulatorViewModel())
        .padding()
        .background(.black)
}
