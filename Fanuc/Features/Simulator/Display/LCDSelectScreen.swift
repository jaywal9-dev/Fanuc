import SwiftUI

struct LCDSelectScreen: View {
    var viewModel: SimulatorViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack {
                Text("SELECT PROGRAM")
                    .font(.system(.caption, design: .monospaced).bold())
                    .foregroundStyle(.fanucYellow)
                Spacer()
                Text("F2:CREATE")
                    .font(.system(size: 8, design: .monospaced))
                    .foregroundStyle(.lcdGreen.opacity(0.5))
            }
            .padding(.bottom, 4)

            if viewModel.savedPrograms.isEmpty {
                VStack(spacing: 8) {
                    Text("No programs found")
                        .font(.system(.caption, design: .monospaced))
                        .foregroundStyle(.lcdGreen.opacity(0.5))

                    Text("Press F2 to create a new program")
                        .font(.system(.caption2, design: .monospaced))
                        .foregroundStyle(.white.opacity(0.3))
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
            } else {
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 1) {
                        ForEach(Array(viewModel.savedPrograms.enumerated()), id: \.element.id) { index, program in
                            let isSelected = index == viewModel.selectCursorIndex

                            HStack(spacing: 8) {
                                Text(isSelected ? ">" : " ")
                                    .font(.system(.caption, design: .monospaced))
                                    .foregroundStyle(.fanucYellow)
                                    .frame(width: 10)

                                Text(program.name)
                                    .font(.system(.caption, design: .monospaced).bold())
                                    .foregroundStyle(isSelected ? .black : .lcdGreen)

                                Spacer()

                                Text("\(program.instructions.count) lines")
                                    .font(.system(.caption2, design: .monospaced))
                                    .foregroundStyle(isSelected ? .black.opacity(0.7) : .lcdGreen.opacity(0.5))
                            }
                            .padding(.vertical, 2)
                            .padding(.horizontal, 4)
                            .background(isSelected ? Color.lcdGreen : Color.clear)
                        }
                    }
                }
            }

            Spacer()

            Text("ENTER to open, arrows to navigate")
                .font(.system(.caption2, design: .monospaced))
                .foregroundStyle(.white.opacity(0.3))
        }
    }
}

#Preview {
    let vm = SimulatorViewModel()
    LCDSelectScreen(viewModel: vm)
        .padding()
        .background(.black)
        .onAppear {
            vm.createProgram(name: "WELD_01")
            vm.createProgram(name: "WELD_02")
            vm.createProgram(name: "TEST_PROG")
            vm.displayMode = .selectScreen
        }
}
