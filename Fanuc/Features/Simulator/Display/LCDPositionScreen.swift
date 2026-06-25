import SwiftUI

struct LCDPositionScreen: View {
    var viewModel: SimulatorViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            ForEach(0..<viewModel.config.axisCount, id: \.self) { index in
                AxisValueRow(
                    label: viewModel.displayLabels[index],
                    value: viewModel.displayValues[index],
                    unit: viewModel.displayUnits[index],
                    isActive: viewModel.activeJogAxis == index
                )
            }

            // Weld status line when welding is active
            if viewModel.activeWeldPhase != .idle && viewModel.activeWeldPhase != .complete {
                Divider()
                    .background(Color.lcdGreen.opacity(0.3))
                    .padding(.vertical, 4)

                HStack(spacing: 12) {
                    Text(viewModel.activeWeldPhase.rawValue)
                        .foregroundStyle(viewModel.activeWeldPhase == .faulted ? .safetyRed : .fanucYellow)

                    if viewModel.activeWeldPhase == .welding {
                        Text(String(format: "%.1fV", viewModel.currentWeldVoltage))
                            .foregroundStyle(.lcdGreen)
                        Text(String(format: "%.0fA", viewModel.currentWeldCurrent))
                            .foregroundStyle(.lcdGreen)
                    }
                }
                .font(.system(.caption2, design: .monospaced))
            }
        }
    }
}

#Preview {
    LCDPositionScreen(viewModel: SimulatorViewModel())
        .padding()
        .background(.black)
}
