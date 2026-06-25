import SwiftUI

struct LCDPositionRegisterScreen: View {
    var viewModel: SimulatorViewModel

    private let axisLabels = ["J1", "J2", "J3", "J4", "J5", "J6"]

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack {
                Text("POSITION REGISTERS (PR[])")
                    .font(.system(.caption, design: .monospaced).bold())
                    .foregroundStyle(.fanucYellow)
                Spacer()
                Text("PR[\(viewModel.prCursorIndex + 1)]")
                    .font(.system(size: 8, design: .monospaced))
                    .foregroundStyle(.fanucYellow)
            }
            .padding(.bottom, 4)

            if viewModel.isPREditing {
                // Axis detail editing view
                prDetailView
            } else {
                // PR list view
                prListView
            }

            Spacer()

            if viewModel.isPREditing {
                Text("Type value + ENTER. F1:RECORD F5:BACK")
                    .font(.system(.caption2, design: .monospaced))
                    .foregroundStyle(.white.opacity(0.3))
            } else {
                Text("ENTER to edit. F1:RECORD F2:CLEAR F5:DONE")
                    .font(.system(.caption2, design: .monospaced))
                    .foregroundStyle(.white.opacity(0.3))
            }
        }
    }

    private var prListView: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 1) {
                ForEach(0..<min(20, viewModel.positionRegisters.count), id: \.self) { index in
                    let isSelected = index == viewModel.prCursorIndex
                    let values = viewModel.positionRegisters[index]
                    let hasData = values.contains(where: { $0 != 0 })

                    HStack(spacing: 4) {
                        Text(isSelected ? ">" : " ")
                            .font(.system(.caption, design: .monospaced))
                            .foregroundStyle(.fanucYellow)
                            .frame(width: 10)

                        Text("PR[\(index + 1)]")
                            .font(.system(.caption2, design: .monospaced).bold())
                            .foregroundStyle(isSelected ? .black : .lcdGreen)
                            .frame(width: 42, alignment: .leading)

                        if !viewModel.positionRegisterComments[index].isEmpty {
                            Text(viewModel.positionRegisterComments[index])
                                .font(.system(size: 7, design: .monospaced))
                                .foregroundStyle(isSelected ? .black.opacity(0.7) : .lcdGreen.opacity(0.6))
                                .frame(width: 55, alignment: .leading)
                                .lineLimit(1)
                        }

                        Spacer()

                        Text(hasData ? "RECORDED" : "UNINIT")
                            .font(.system(size: 7, design: .monospaced))
                            .foregroundStyle(isSelected
                                ? .black.opacity(0.6)
                                : (hasData ? .lcdGreen.opacity(0.5) : .lcdGreen.opacity(0.25)))
                    }
                    .padding(.vertical, 2)
                    .padding(.horizontal, 4)
                    .background(isSelected ? Color.lcdGreen : Color.clear)
                }
            }
        }
    }

    private var prDetailView: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack {
                Text("PR[\(viewModel.prCursorIndex + 1)]")
                    .font(.system(.caption, design: .monospaced).bold())
                    .foregroundStyle(.fanucYellow)
                if !viewModel.positionRegisterComments[viewModel.prCursorIndex].isEmpty {
                    Text("- \(viewModel.positionRegisterComments[viewModel.prCursorIndex])")
                        .font(.system(size: 8, design: .monospaced))
                        .foregroundStyle(.lcdGreen.opacity(0.5))
                }
                Spacer()
            }
            .padding(.bottom, 2)

            ForEach(0..<6, id: \.self) { axis in
                let isSelected = axis == viewModel.prAxisCursorIndex
                let value = viewModel.positionRegisters[viewModel.prCursorIndex][axis]

                HStack(spacing: 8) {
                    Text(isSelected ? ">" : " ")
                        .font(.system(.caption, design: .monospaced))
                        .foregroundStyle(.fanucYellow)
                        .frame(width: 10)

                    Text(axisLabels[axis])
                        .font(.system(.caption, design: .monospaced).bold())
                        .foregroundStyle(isSelected ? .black : .lcdGreen)
                        .frame(width: 24, alignment: .leading)

                    Text(":")
                        .font(.system(.caption2, design: .monospaced))
                        .foregroundStyle(isSelected ? .black.opacity(0.7) : .lcdGreen.opacity(0.5))

                    if isSelected && !viewModel.inputBuffer.isEmpty {
                        Text(viewModel.inputBuffer + "_")
                            .font(.system(.caption, design: .monospaced).bold())
                            .foregroundStyle(.fanucYellow)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    } else {
                        Text(String(format: "%.3f", value))
                            .font(.system(.caption, design: .monospaced))
                            .foregroundStyle(isSelected ? .black : .lcdGreen)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    }

                    Text(axis < 3 ? "deg" : "deg")
                        .font(.system(size: 7, design: .monospaced))
                        .foregroundStyle(isSelected ? .black.opacity(0.5) : .lcdGreen.opacity(0.3))
                        .frame(width: 24)
                }
                .padding(.vertical, 3)
                .padding(.horizontal, 4)
                .background(isSelected ? Color.lcdGreen : Color.clear)
            }
        }
    }
}

#Preview {
    let vm = SimulatorViewModel()
    LCDPositionRegisterScreen(viewModel: vm)
        .padding()
        .background(.black)
        .onAppear {
            vm.positionRegisters[0] = [10.5, 20.3, -15.0, 90.0, 0.0, 45.0]
            vm.displayMode = .dataPositionRegisterScreen
        }
}
