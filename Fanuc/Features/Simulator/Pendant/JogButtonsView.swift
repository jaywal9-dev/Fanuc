import SwiftUI

/// Compact 2-column jog layout (training aid - not on real pendant face)
struct JogButtonsView: View {
    var viewModel: SimulatorViewModel

    var body: some View {
        VStack(spacing: 3) {
            HStack {
                Text("JOG")
                    .font(.system(size: 7, weight: .bold, design: .monospaced))
                    .foregroundStyle(.fanucYellow.opacity(0.6))
                Spacer()
                Text(viewModel.coordinateFrame.displayName)
                    .font(.system(size: 7, weight: .bold, design: .monospaced))
                    .foregroundStyle(.fanucYellow)
                    .padding(.horizontal, 4)
                    .padding(.vertical, 1)
                    .background(Color.fanucYellow.opacity(0.12), in: RoundedRectangle(cornerRadius: 2))
            }

            HStack(spacing: 8) {
                VStack(spacing: 2) {
                    ForEach(0..<3, id: \.self) { i in jogRow(index: i) }
                }
                VStack(spacing: 2) {
                    ForEach(3..<viewModel.config.axisCount, id: \.self) { i in jogRow(index: i) }
                }
            }
        }
        .padding(6)
        .background(
            RoundedRectangle(cornerRadius: 5)
                .fill(Color(white: 0.07))
                .overlay(RoundedRectangle(cornerRadius: 5).stroke(Color.white.opacity(0.05), lineWidth: 0.5))
        )
    }

    private func jogRow(index: Int) -> some View {
        HStack(spacing: 2) {
            Text(viewModel.displayLabels[index])
                .font(.system(size: 8, weight: .bold, design: .monospaced))
                .foregroundStyle(viewModel.activeJogAxis == index ? .fanucYellow : .white.opacity(0.6))
                .frame(width: 18, alignment: .trailing)
            JogButton(label: "+", axis: index, direction: .positive, viewModel: viewModel)
            JogButton(label: "\u{2212}", axis: index, direction: .negative, viewModel: viewModel)
        }
    }
}

#Preview {
    JogButtonsView(viewModel: SimulatorViewModel())
        .padding()
        .background(Color.pendantBody)
}
