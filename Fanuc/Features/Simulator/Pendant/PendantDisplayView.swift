import SwiftUI

struct PendantDisplayView: View {
    var viewModel: SimulatorViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            // Header row
            HStack {
                Text(viewModel.coordinateFrame.displayName)
                    .font(.system(.caption, design: .monospaced).bold())
                    .foregroundStyle(.fanucYellow)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(.fanucYellow.opacity(0.2), in: RoundedRectangle(cornerRadius: 3))

                Spacer()

                Text("SPD: \(viewModel.speedOverride)%")
                    .font(.system(.caption, design: .monospaced))
                    .foregroundStyle(.lcdGreen)
            }
            .padding(.bottom, 4)

            // Axis values
            ForEach(0..<viewModel.config.axisCount, id: \.self) { index in
                AxisValueRow(
                    label: viewModel.displayLabels[index],
                    value: viewModel.displayValues[index],
                    unit: viewModel.displayUnits[index],
                    isActive: viewModel.activeJogAxis == index
                )
            }
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(.black)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.lcdGreen.opacity(0.3), lineWidth: 1)
                )
        )
    }
}

#Preview {
    PendantDisplayView(viewModel: SimulatorViewModel())
        .padding()
        .background(Color.pendantDark)
}
