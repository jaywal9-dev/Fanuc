import SwiftUI

struct LCDDataTypeSelectScreen: View {
    var viewModel: SimulatorViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("DATA")
                .font(.system(.caption, design: .monospaced).bold())
                .foregroundStyle(.fanucYellow)
                .padding(.bottom, 4)

            ForEach(Array(SimulatorViewModel.dataTypeItems.enumerated()), id: \.offset) { index, item in
                let isSelected = index == viewModel.dataTypeCursorIndex

                HStack(spacing: 8) {
                    Text(isSelected ? ">" : " ")
                        .font(.system(.caption, design: .monospaced))
                        .foregroundStyle(.fanucYellow)
                        .frame(width: 10)

                    Text("\(index + 1)")
                        .font(.system(.caption2, design: .monospaced))
                        .foregroundStyle(.lcdGreen.opacity(0.5))
                        .frame(width: 14)

                    Image(systemName: iconForDataType(index))
                        .font(.system(size: 10))
                        .foregroundStyle(isSelected ? .fanucYellow : .lcdGreen)
                        .frame(width: 16)

                    Text(item)
                        .font(.system(.caption, design: .monospaced).bold())
                        .foregroundStyle(isSelected ? .black : .lcdGreen)

                    Spacer()
                }
                .padding(.vertical, 3)
                .padding(.horizontal, 4)
                .background(isSelected ? Color.lcdGreen : Color.clear)
            }

            Spacer()

            Text("Use arrows to navigate, ENTER to select")
                .font(.system(.caption2, design: .monospaced))
                .foregroundStyle(.white.opacity(0.3))
        }
    }

    private func iconForDataType(_ index: Int) -> String {
        switch index {
        case 0: return "number"
        case 1: return "move.3d"
        case 2: return "bolt.horizontal"
        case 3: return "flame"
        default: return "doc"
        }
    }
}

#Preview {
    LCDDataTypeSelectScreen(viewModel: SimulatorViewModel())
        .padding()
        .background(.black)
}
