import SwiftUI

struct LCDMenuScreen: View {
    var viewModel: SimulatorViewModel

    private let menuItems = [
        (icon: "gauge.medium", label: "STATUS", description: "Position display"),
        (icon: "doc.text", label: "PROGRAM", description: "Program select"),
        (icon: "tablecells", label: "DATA", description: "Registers & data"),
        (icon: "flame", label: "WELD SETUP", description: "Weld schedules"),
        (icon: "bolt.horizontal", label: "I/O", description: "Input/Output"),
        (icon: "exclamationmark.triangle", label: "ALARMS", description: "Alarm history")
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("MENU")
                .font(.system(.caption, design: .monospaced).bold())
                .foregroundStyle(.fanucYellow)
                .padding(.bottom, 4)

            ForEach(Array(menuItems.enumerated()), id: \.offset) { index, item in
                let isSelected = index == viewModel.menuCursorIndex

                HStack(spacing: 8) {
                    Text(isSelected ? ">" : " ")
                        .font(.system(.caption, design: .monospaced))
                        .foregroundStyle(.fanucYellow)
                        .frame(width: 10)

                    Text("\(index + 1)")
                        .font(.system(.caption2, design: .monospaced))
                        .foregroundStyle(.lcdGreen.opacity(0.5))
                        .frame(width: 14)

                    Image(systemName: item.icon)
                        .font(.system(size: 10))
                        .foregroundStyle(isSelected ? .fanucYellow : .lcdGreen)
                        .frame(width: 16)

                    Text(item.label)
                        .font(.system(.caption, design: .monospaced).bold())
                        .foregroundStyle(isSelected ? .black : .lcdGreen)

                    Spacer()

                    Text(item.description)
                        .font(.system(.caption2, design: .monospaced))
                        .foregroundStyle(.lcdGreen.opacity(0.4))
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
}

#Preview {
    LCDMenuScreen(viewModel: SimulatorViewModel())
        .padding()
        .background(.black)
}
