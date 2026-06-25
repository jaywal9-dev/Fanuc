import SwiftUI

/// Execution control keys (compact, matching real iPendant):
/// Row 1: SHIFT | FWD  | BWD
/// Row 2: RESET | STEP | ITEM
struct ControlKeysView: View {
    var viewModel: SimulatorViewModel

    private let keyH: CGFloat = 30
    private let sp: CGFloat = 3

    var body: some View {
        VStack(spacing: sp) {
            HStack(spacing: sp) {
                PendantKey("SHIFT", color: .pendantBlue, fontSize: 8, height: keyH,
                           isActive: viewModel.isShiftActive) {
                    viewModel.toggleShift()
                }
                PendantKey("FWD", icon: "forward.fill", color: .pendantGreen, fontSize: 8, height: keyH) {
                    if viewModel.isShiftActive && !viewModel.isProgramRunning {
                        viewModel.runProgram()
                        viewModel.isShiftActive = false
                    } else if viewModel.isProgramRunning {
                        viewModel.pauseProgram()
                    } else {
                        viewModel.stepForward()
                    }
                }
                PendantKey("BWD", icon: "backward.fill", color: .pendantGreen, fontSize: 8, height: keyH) {
                    viewModel.stepBackward()
                }
            }

            HStack(spacing: sp) {
                PendantKey("RESET", color: .safetyRed, fontSize: 8, height: keyH) {
                    viewModel.clearFault()
                }
                PendantKey("STEP", color: .pendantBlue, fontSize: 8, height: keyH,
                           isActive: viewModel.isStepMode) {
                    viewModel.isStepMode.toggle()
                }
                PendantKey("HOME", icon: "house.fill", color: .pendantGray, fontSize: 8, height: keyH) {
                    viewModel.resetToHome()
                }
            }
        }
    }
}

#Preview {
    ControlKeysView(viewModel: SimulatorViewModel())
        .padding()
        .background(Color.pendantBody)
}
