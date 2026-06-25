import SwiftUI

struct StatusIndicatorView: View {
    var viewModel: SimulatorViewModel

    var body: some View {
        HStack(spacing: 12) {
            StatusLight(label: "SRVO", isOn: viewModel.isServoOn && !viewModel.isEStopPressed, onColor: .safetyGreen)
            StatusLight(label: "RUN", isOn: viewModel.activeJogAxis != nil || viewModel.isProgramRunning, onColor: .safetyGreen)
            StatusLight(label: "WELD", isOn: viewModel.activeWeldPhase == .welding, onColor: .fanucYellow)
            StatusLight(label: "FAULT", isOn: viewModel.isFaulted || viewModel.isEStopPressed, onColor: .safetyRed)
        }
    }
}

struct StatusLight: View {
    let label: String
    let isOn: Bool
    let onColor: Color

    var body: some View {
        VStack(spacing: 3) {
            Circle()
                .fill(isOn ? onColor : onColor.opacity(0.15))
                .frame(width: 12, height: 12)
                .overlay(
                    Circle()
                        .stroke(onColor.opacity(0.4), lineWidth: 1)
                )
            Text(label)
                .font(.system(size: 8, weight: .medium, design: .monospaced))
                .foregroundStyle(.white.opacity(0.5))
        }
    }
}

#Preview {
    StatusIndicatorView(viewModel: SimulatorViewModel())
        .padding()
        .background(Color.pendantDark)
}
