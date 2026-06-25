import SwiftUI

struct LCDRegisterScreen: View {
    var viewModel: SimulatorViewModel

    private var pageStart: Int {
        let page = viewModel.registerCursorIndex / SimulatorViewModel.registerPageSize
        return page * SimulatorViewModel.registerPageSize
    }

    private var pageEnd: Int {
        min(pageStart + SimulatorViewModel.registerPageSize, viewModel.dataRegisters.count)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack {
                Text("REGISTERS (R[])")
                    .font(.system(.caption, design: .monospaced).bold())
                    .foregroundStyle(.fanucYellow)
                Spacer()
                Text("\(pageStart + 1)-\(pageEnd) / \(viewModel.dataRegisters.count)")
                    .font(.system(size: 8, design: .monospaced))
                    .foregroundStyle(.lcdGreen.opacity(0.5))
            }
            .padding(.bottom, 4)

            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 1) {
                    ForEach(pageStart..<pageEnd, id: \.self) { index in
                        let isSelected = index == viewModel.registerCursorIndex

                        HStack(spacing: 4) {
                            Text(isSelected ? ">" : " ")
                                .font(.system(.caption, design: .monospaced))
                                .foregroundStyle(.fanucYellow)
                                .frame(width: 10)

                            Text("R[\(index + 1)]")
                                .font(.system(.caption2, design: .monospaced).bold())
                                .foregroundStyle(isSelected ? .black : .lcdGreen)
                                .frame(width: 42, alignment: .leading)

                            Text("=")
                                .font(.system(.caption2, design: .monospaced))
                                .foregroundStyle(isSelected ? .black.opacity(0.7) : .lcdGreen.opacity(0.5))

                            if isSelected && !viewModel.inputBuffer.isEmpty {
                                Text(viewModel.inputBuffer + "_")
                                    .font(.system(.caption2, design: .monospaced).bold())
                                    .foregroundStyle(.fanucYellow)
                                    .frame(maxWidth: .infinity, alignment: .trailing)
                            } else {
                                Text(formatRegisterValue(viewModel.dataRegisters[index]))
                                    .font(.system(.caption2, design: .monospaced))
                                    .foregroundStyle(isSelected ? .black : .lcdGreen)
                                    .frame(maxWidth: .infinity, alignment: .trailing)
                            }

                            if !viewModel.dataRegisterComments[index].isEmpty {
                                Text(viewModel.dataRegisterComments[index])
                                    .font(.system(size: 7, design: .monospaced))
                                    .foregroundStyle(isSelected ? .black.opacity(0.6) : .lcdGreen.opacity(0.4))
                                    .lineLimit(1)
                                    .frame(width: 60, alignment: .trailing)
                            }
                        }
                        .padding(.vertical, 2)
                        .padding(.horizontal, 4)
                        .background(isSelected ? Color.lcdGreen : Color.clear)
                    }
                }
            }

            Spacer()

            Text("Type value + ENTER. F1:CLEAR F5:DONE")
                .font(.system(.caption2, design: .monospaced))
                .foregroundStyle(.white.opacity(0.3))
        }
    }

    private func formatRegisterValue(_ value: Double) -> String {
        if value == value.rounded() && abs(value) < 1_000_000 {
            return String(format: "%.0f", value)
        }
        return String(format: "%.2f", value)
    }
}

#Preview {
    let vm = SimulatorViewModel()
    LCDRegisterScreen(viewModel: vm)
        .padding()
        .background(.black)
        .onAppear {
            vm.dataRegisters[0] = 42.0
            vm.dataRegisters[1] = 156.0
            vm.dataRegisters[2] = 3.14
        }
}
