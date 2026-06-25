import SwiftUI

/// Compact status strip shown in the Simulator (pendant) tab.
/// The full robot arm visualization now lives in the dedicated Robot tab.
struct RobotPositionView: View {
    var viewModel: SimulatorViewModel

    var body: some View {
        VStack(spacing: 8) {
            // Speed, coordinate frame, and servo status
            HStack {
                Text(viewModel.coordinateFrame.displayName)
                    .font(.system(.caption, design: .monospaced).bold())
                    .foregroundStyle(Color.fanucYellow)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.fanucYellow.opacity(0.15), in: Capsule())

                Label("SPD: \(viewModel.speedOverride)%", systemImage: "gauge.medium")
                    .font(.system(.caption, design: .monospaced))
                    .foregroundStyle(.secondary)

                Spacer()

                if viewModel.isEStopPressed {
                    Label("E-STOP", systemImage: "exclamationmark.octagon.fill")
                        .font(.system(.caption2, design: .monospaced).bold())
                        .foregroundStyle(.safetyRed)
                } else if viewModel.isServoOn {
                    Label("Servo ON", systemImage: "power")
                        .font(.caption2)
                        .foregroundStyle(.safetyGreen)
                } else {
                    Label("Servo OFF", systemImage: "power")
                        .font(.caption2)
                        .foregroundStyle(.safetyRed)
                }
            }

            // Program info
            if let program = viewModel.currentProgram {
                HStack {
                    Label(program.name, systemImage: "doc.text")
                        .font(.caption)
                    Spacer()
                    if viewModel.isProgramRunning {
                        Text("RUNNING")
                            .font(.system(.caption2, design: .monospaced).bold())
                            .foregroundStyle(.safetyGreen)
                    } else if viewModel.isProgramPaused {
                        Text("PAUSED")
                            .font(.system(.caption2, design: .monospaced).bold())
                            .foregroundStyle(.fanucYellow)
                    }
                }
                .foregroundStyle(.secondary)
            }

            // Joint limit warning
            if let warning = viewModel.jointLimitWarning {
                Label(warning, systemImage: "exclamationmark.triangle.fill")
                    .font(.system(.caption, design: .monospaced).bold())
                    .foregroundStyle(.orange)
                    .transition(.opacity)
                    .animation(.easeInOut(duration: 0.2), value: viewModel.jointLimitWarning)
            }

            // Weld status
            if viewModel.activeWeldPhase != .idle && viewModel.activeWeldPhase != .complete {
                HStack(spacing: 12) {
                    Circle()
                        .fill(viewModel.activeWeldPhase == .welding ? Color.fanucYellow : Color.safetyRed)
                        .frame(width: 8, height: 8)
                    Text(viewModel.activeWeldPhase.rawValue)
                        .font(.system(.caption, design: .monospaced).bold())
                        .foregroundStyle(viewModel.activeWeldPhase == .faulted ? .safetyRed : .fanucYellow)
                    Spacer()
                    if viewModel.activeWeldPhase == .welding {
                        Text(String(format: "%.1fV  %.0fA", viewModel.currentWeldVoltage, viewModel.currentWeldCurrent))
                            .font(.system(.caption, design: .monospaced))
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
    }
}

#Preview {
    RobotPositionView(viewModel: SimulatorViewModel())
}
