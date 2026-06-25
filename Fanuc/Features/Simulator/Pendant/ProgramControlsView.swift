import SwiftUI

struct ProgramControlsView: View {
    var viewModel: SimulatorViewModel

    var body: some View {
        HStack(spacing: 8) {
            // BWD button
            PendantButton("BWD", icon: "backward.fill", height: 40) {
                viewModel.stepBackward()
            }

            // FWD button
            PendantButton("FWD", icon: "forward.fill", color: viewModel.isProgramRunning ? .safetyGreen : .pendantGray, height: 40) {
                if viewModel.isShiftActive && !viewModel.isProgramRunning {
                    viewModel.runProgram()
                    viewModel.isShiftActive = false
                } else if viewModel.isProgramRunning {
                    viewModel.pauseProgram()
                } else {
                    viewModel.stepForward()
                }
            }
        }
    }
}

#Preview {
    ProgramControlsView(viewModel: SimulatorViewModel())
        .padding()
        .background(Color.pendantDark)
}
