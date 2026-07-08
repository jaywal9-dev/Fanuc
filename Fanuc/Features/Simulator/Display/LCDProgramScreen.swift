import SwiftUI

struct LCDProgramScreen: View {
    var viewModel: SimulatorViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            if let program = viewModel.currentProgram {
                if program.instructions.isEmpty {
                    Text("[Empty Program]")
                        .font(.system(.caption, design: .monospaced))
                        .foregroundStyle(.lcdGreen.opacity(0.5))
                        .padding(.vertical, 8)

                    Text("Press F1 (POINT) to teach a position")
                        .font(.system(.caption2, design: .monospaced))
                        .foregroundStyle(.white.opacity(0.4))
                } else {
                    ScrollViewReader { proxy in
                        ScrollView(.vertical, showsIndicators: false) {
                            VStack(alignment: .leading, spacing: 1) {
                                ForEach(Array(program.instructions.enumerated()), id: \.element.id) { index, instruction in
                                    programLine(instruction: instruction, index: index)
                                        .id(index)
                                }
                            }
                        }
                        .onChange(of: viewModel.programCursorLine) { _, newValue in
                            withAnimation(.easeInOut(duration: 0.2)) {
                                proxy.scrollTo(newValue, anchor: .center)
                            }
                        }
                    }
                }

                // Position count and cursor info
                HStack {
                    Text("P:\(program.positions.count)")
                        .foregroundStyle(.lcdGreen.opacity(0.5))
                    Spacer()
                    if viewModel.isProgramRunning {
                        Text("RUNNING")
                            .foregroundStyle(.safetyGreen)
                    } else if viewModel.isProgramPaused {
                        Text("PAUSED")
                            .foregroundStyle(.fanucYellow)
                    } else {
                        Text("F3:Run  F5:Back")
                            .foregroundStyle(.white.opacity(0.3))
                    }
                    Text("L:\(viewModel.programCursorLine + 1)/\(program.instructions.count)")
                        .foregroundStyle(.lcdGreen.opacity(0.5))
                }
                .font(.system(.caption2, design: .monospaced))
                .padding(.top, 4)
            } else {
                Text("No program loaded")
                    .font(.system(.caption, design: .monospaced))
                    .foregroundStyle(.lcdGreen.opacity(0.5))
                    .padding(.vertical, 8)

                Text("Press SELECT to open a program")
                    .font(.system(.caption2, design: .monospaced))
                    .foregroundStyle(.white.opacity(0.4))
            }
        }
    }

    @ViewBuilder
    private func programLine(instruction: TPInstruction, index: Int) -> some View {
        let isCursor = index == viewModel.programCursorLine
        let isExecuting = isCursor && viewModel.isProgramRunning

        HStack(spacing: 0) {
            if isExecuting {
                Image(systemName: "arrowtriangle.right.fill")
                    .font(.system(size: 8))
                    .foregroundStyle(.safetyGreen)
                    .frame(width: 12)
            } else if isCursor {
                Image(systemName: "chevron.right")
                    .font(.system(size: 8))
                    .foregroundStyle(.fanucYellow)
                    .frame(width: 12)
            } else {
                Spacer()
                    .frame(width: 12)
            }

            Text(instruction.displayText)
                .font(.system(.caption2, design: .monospaced))
                .foregroundStyle(isCursor ? .black : isWeldInstruction(instruction) ? .fanucYellow : .lcdGreen)
                .lineLimit(1)
        }
        .padding(.vertical, 1)
        .padding(.horizontal, 2)
        .background(isCursor ? Color.lcdGreen : Color.clear)
    }

    private func isWeldInstruction(_ instruction: TPInstruction) -> Bool {
        switch instruction.type {
        case .arcStart, .arcEnd: return true
        default: return false
        }
    }
}

#Preview {
    let vm = SimulatorViewModel()
    LCDProgramScreen(viewModel: vm)
        .padding()
        .background(.black)
        .onAppear {
            vm.createProgram(name: "WELD_01")
            vm.addInstruction(.jointMove(positionIndex: 1, speedPercent: 50, termination: .fine))
            vm.addInstruction(.linearMove(positionIndex: 2, speedMmSec: 100, termination: .fine))
            vm.addInstruction(.arcStart(scheduleIndex: 1))
            vm.addInstruction(.linearMove(positionIndex: 3, speedMmSec: 30, termination: .cnt))
            vm.addInstruction(.arcEnd(scheduleIndex: 1))
            vm.addInstruction(.jointMove(positionIndex: 1, speedPercent: 100, termination: .fine))
        }
}
