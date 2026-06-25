import SwiftUI

struct LCDIOScreen: View {
    var viewModel: SimulatorViewModel

    private let sectionLabels = ["DI", "DO", "RI", "RO"]

    private var currentValues: [Bool] {
        switch viewModel.ioSectionIndex {
        case 0: return viewModel.digitalInputs
        case 1: return viewModel.digitalOutputs
        case 2: return viewModel.robotInputs
        case 3: return viewModel.robotOutputs
        default: return []
        }
    }

    private var currentComments: [String] {
        switch viewModel.ioSectionIndex {
        case 0: return viewModel.diComments
        case 1: return viewModel.doComments
        case 2: return Array(repeating: "", count: 4)
        case 3: return Array(repeating: "", count: 4)
        default: return []
        }
    }

    private var isOutput: Bool {
        viewModel.ioSectionIndex == 1 || viewModel.ioSectionIndex == 3
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            // Header with section tabs
            HStack(spacing: 0) {
                Text("I/O")
                    .font(.system(.caption, design: .monospaced).bold())
                    .foregroundStyle(.fanucYellow)
                    .padding(.trailing, 8)

                ForEach(0..<4, id: \.self) { index in
                    Text(sectionLabels[index])
                        .font(.system(size: 9, weight: .bold, design: .monospaced))
                        .foregroundStyle(index == viewModel.ioSectionIndex ? .black : .lcdGreen)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(index == viewModel.ioSectionIndex ? Color.fanucYellow : Color.clear)
                }

                Spacer()
            }
            .padding(.bottom, 4)

            // I/O list
            ForEach(0..<currentValues.count, id: \.self) { index in
                let isSelected = index == viewModel.ioCursorIndex
                let value = currentValues[index]

                HStack(spacing: 6) {
                    Text(isSelected ? ">" : " ")
                        .font(.system(.caption, design: .monospaced))
                        .foregroundStyle(.fanucYellow)
                        .frame(width: 10)

                    Text("\(sectionLabels[viewModel.ioSectionIndex])[\(index + 1)]")
                        .font(.system(.caption2, design: .monospaced).bold())
                        .foregroundStyle(isSelected ? .black : .lcdGreen)
                        .frame(width: 42, alignment: .leading)

                    // Status indicator
                    Circle()
                        .fill(value ? Color.green : Color.red.opacity(0.5))
                        .frame(width: 8, height: 8)
                        .overlay(
                            Circle()
                                .stroke(Color.white.opacity(0.3), lineWidth: 0.5)
                        )

                    Text(value ? "ON " : "OFF")
                        .font(.system(.caption2, design: .monospaced).bold())
                        .foregroundStyle(isSelected
                            ? .black
                            : (value ? .green : .lcdGreen.opacity(0.5)))
                        .frame(width: 28)

                    if index < currentComments.count && !currentComments[index].isEmpty {
                        Text(currentComments[index])
                            .font(.system(size: 7, design: .monospaced))
                            .foregroundStyle(isSelected ? .black.opacity(0.6) : .lcdGreen.opacity(0.4))
                            .lineLimit(1)
                    }

                    Spacer()
                }
                .padding(.vertical, 2)
                .padding(.horizontal, 4)
                .background(isSelected ? Color.lcdGreen : Color.clear)
            }

            Spacer()

            HStack(spacing: 0) {
                if isOutput {
                    Text("ENTER:Toggle  F1:ON  F2:OFF")
                } else {
                    Text("F3:SIM  Left/Right: Switch type")
                }
            }
            .font(.system(.caption2, design: .monospaced))
            .foregroundStyle(.white.opacity(0.3))
        }
    }
}

#Preview {
    let vm = SimulatorViewModel()
    LCDIOScreen(viewModel: vm)
        .padding()
        .background(.black)
        .onAppear {
            vm.digitalInputs[0] = true
            vm.digitalInputs[2] = true
            vm.digitalOutputs[0] = true
        }
}
