import SwiftUI

struct LCDAlarmScreen: View {
    var viewModel: SimulatorViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text("ALARMS")
                    .font(.system(.caption, design: .monospaced).bold())
                    .foregroundStyle(.safetyRed)
                Spacer()
                Text("F5:RESET")
                    .font(.system(size: 8, design: .monospaced))
                    .foregroundStyle(.lcdGreen.opacity(0.5))
            }

            Divider()
                .background(Color.safetyRed.opacity(0.3))

            if viewModel.isEStopPressed {
                alarmRow(
                    code: "SRVO-001",
                    message: "Emergency stop pressed",
                    severity: .critical
                )
            }

            if let fault = viewModel.activeWeldFault {
                alarmRow(
                    code: String(fault.rawValue.prefix(7)),
                    message: String(fault.rawValue.dropFirst(9)),
                    severity: .error
                )

                // Resolution hint
                VStack(alignment: .leading, spacing: 2) {
                    Text("RESOLUTION:")
                        .font(.system(.caption2, design: .monospaced).bold())
                        .foregroundStyle(.fanucYellow)
                    Text(fault.resolution)
                        .font(.system(.caption2, design: .monospaced))
                        .foregroundStyle(.lcdGreen.opacity(0.7))
                }
                .padding(.top, 8)
            }

            if !viewModel.isEStopPressed && viewModel.activeWeldFault == nil && !viewModel.isFaulted {
                Text("No active alarms")
                    .font(.system(.caption, design: .monospaced))
                    .foregroundStyle(.safetyGreen)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
            }

            Spacer()
        }
    }

    private enum AlarmSeverity {
        case critical, error

        var color: Color {
            switch self {
            case .critical: return .safetyRed
            case .error: return .fanucYellow
            }
        }
    }

    private func alarmRow(code: String, message: String, severity: AlarmSeverity) -> some View {
        HStack(spacing: 6) {
            Circle()
                .fill(severity.color)
                .frame(width: 8, height: 8)

            Text(code)
                .font(.system(.caption2, design: .monospaced).bold())
                .foregroundStyle(severity.color)

            Text(message)
                .font(.system(.caption2, design: .monospaced))
                .foregroundStyle(.lcdGreen)
                .lineLimit(1)
        }
        .padding(.vertical, 2)
    }
}

#Preview {
    let vm = SimulatorViewModel()
    LCDAlarmScreen(viewModel: vm)
        .padding()
        .background(.black)
        .onAppear {
            vm.simulateWeldFault(.wireStick)
        }
}
