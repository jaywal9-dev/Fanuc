import SwiftUI

struct LCDFctnMenuScreen: View {
    var viewModel: SimulatorViewModel

    private let iconNames = [
        "xmark.octagon",
        "stop.circle",
        "arrow.triangle.swap",
        "bolt.slash",
        "eraser"
    ]

    private let descriptions = [
        "Stop all programs and motion",
        "Abort current program only",
        "Switch active robot group",
        "Reset all simulated I/O",
        "Zero all numeric registers"
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("FCTN")
                .font(.system(.caption, design: .monospaced).bold())
                .foregroundStyle(.fanucYellow)
                .padding(.bottom, 4)

            ForEach(Array(SimulatorViewModel.fctnMenuItems.enumerated()), id: \.offset) { index, item in
                let isSelected = index == viewModel.fctnCursorIndex

                HStack(spacing: 8) {
                    Text(isSelected ? ">" : " ")
                        .font(.system(.caption, design: .monospaced))
                        .foregroundStyle(.fanucYellow)
                        .frame(width: 10)

                    Text("\(index + 1)")
                        .font(.system(.caption2, design: .monospaced))
                        .foregroundStyle(.lcdGreen.opacity(0.5))
                        .frame(width: 14)

                    Image(systemName: iconNames[index])
                        .font(.system(size: 10))
                        .foregroundStyle(isSelected ? .fanucYellow : .lcdGreen)
                        .frame(width: 16)

                    VStack(alignment: .leading, spacing: 1) {
                        Text(item)
                            .font(.system(.caption, design: .monospaced).bold())
                            .foregroundStyle(isSelected ? .black : .lcdGreen)

                        Text(descriptions[index])
                            .font(.system(size: 7, design: .monospaced))
                            .foregroundStyle(isSelected ? .black.opacity(0.6) : .lcdGreen.opacity(0.35))
                    }

                    Spacer()
                }
                .padding(.vertical, 3)
                .padding(.horizontal, 4)
                .background(isSelected ? Color.lcdGreen : Color.clear)
            }

            Spacer()

            Text("Use arrows to navigate, ENTER to execute")
                .font(.system(.caption2, design: .monospaced))
                .foregroundStyle(.white.opacity(0.3))
        }
    }
}

#Preview {
    LCDFctnMenuScreen(viewModel: SimulatorViewModel())
        .padding()
        .background(.black)
}
