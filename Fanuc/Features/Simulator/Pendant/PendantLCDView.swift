import SwiftUI

struct PendantLCDView: View {
    var viewModel: SimulatorViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Status bar at top of LCD
            lcdStatusBar

            Divider()
                .background(Color.lcdGreen.opacity(0.3))

            // Main content area
            Group {
                switch viewModel.displayMode {
                case .positionDisplay:
                    LCDPositionScreen(viewModel: viewModel)
                case .programEditor:
                    LCDProgramScreen(viewModel: viewModel)
                case .programRunning:
                    LCDProgramScreen(viewModel: viewModel)
                case .weldScheduleEditor:
                    LCDWeldScheduleScreen(viewModel: viewModel)
                case .menuScreen:
                    LCDMenuScreen(viewModel: viewModel)
                case .selectScreen:
                    LCDSelectScreen(viewModel: viewModel)
                case .alarmScreen:
                    LCDAlarmScreen(viewModel: viewModel)
                case .dataTypeSelect:
                    LCDDataTypeSelectScreen(viewModel: viewModel)
                case .dataRegisterScreen:
                    LCDRegisterScreen(viewModel: viewModel)
                case .dataPositionRegisterScreen:
                    LCDPositionRegisterScreen(viewModel: viewModel)
                case .ioScreen:
                    LCDIOScreen(viewModel: viewModel)
                case .fctnMenu:
                    LCDFctnMenuScreen(viewModel: viewModel)
                }
            }
            .frame(minHeight: 160)
        }
        .padding(10)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(.black)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.lcdGreen.opacity(0.3), lineWidth: 1)
                )
        )
    }

    private var lcdStatusBar: some View {
        HStack {
            Text(viewModel.coordinateFrame.displayName)
                .font(.system(.caption2, design: .monospaced).bold())
                .foregroundStyle(.fanucYellow)
                .padding(.horizontal, 4)
                .padding(.vertical, 1)
                .background(.fanucYellow.opacity(0.2), in: RoundedRectangle(cornerRadius: 2))

            if let program = viewModel.currentProgram {
                Text(program.name)
                    .font(.system(.caption2, design: .monospaced))
                    .foregroundStyle(.lcdGreen)
            }

            Spacer()

            if viewModel.isStepMode {
                Text("STEP")
                    .font(.system(.caption2, design: .monospaced))
                    .foregroundStyle(.fanucYellow)
            }

            Text("SPD:\(viewModel.speedOverride)%")
                .font(.system(.caption2, design: .monospaced))
                .foregroundStyle(.lcdGreen)
        }
        .padding(.bottom, 4)
    }
}

#Preview {
    PendantLCDView(viewModel: SimulatorViewModel())
        .padding()
        .background(Color.pendantDark)
}
