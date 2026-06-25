import SwiftUI

/// Emergency stop mushroom button matching real Fanuc iPendant
struct EStopButton: View {
    var viewModel: SimulatorViewModel

    var body: some View {
        Button {
            if viewModel.isTrainingMode {
                viewModel.showButtonInfo(.eStop)
            } else {
                viewModel.toggleEStop()
            }
        } label: {
            ZStack {
                // Yellow hazard ring (base)
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [Color.fanucYellow, Color.fanucYellow.opacity(0.7)],
                            center: .center,
                            startRadius: 16,
                            endRadius: 26
                        )
                    )
                    .frame(width: 52, height: 52)

                // Red mushroom cap
                Circle()
                    .fill(
                        RadialGradient(
                            colors: viewModel.isEStopPressed
                                ? [Color.safetyRed.opacity(0.4), Color.safetyRed.opacity(0.25)]
                                : [Color(red: 0.95, green: 0.15, blue: 0.10), Color.safetyRed, Color(red: 0.5, green: 0, blue: 0)],
                            center: UnitPoint(x: 0.4, y: 0.35),
                            startRadius: 0,
                            endRadius: 22
                        )
                    )
                    .frame(width: 40, height: 40)
                    .shadow(color: viewModel.isEStopPressed ? .clear : .red.opacity(0.4), radius: 6)

                // Highlight
                if !viewModel.isEStopPressed {
                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [.white.opacity(0.3), .clear],
                                center: UnitPoint(x: 0.35, y: 0.3),
                                startRadius: 0,
                                endRadius: 12
                            )
                        )
                        .frame(width: 36, height: 36)
                }

                // Label
                VStack(spacing: -1) {
                    Text("E")
                        .font(.system(size: 10, weight: .heavy, design: .rounded))
                    Text("STOP")
                        .font(.system(size: 6, weight: .heavy, design: .rounded))
                }
                .foregroundStyle(.white)
            }
        }
        .sensoryFeedback(.impact(flexibility: .rigid, intensity: 1.0), trigger: viewModel.isEStopPressed)
        .accessibilityLabel(viewModel.isEStopPressed ? "Emergency stop engaged. Tap to release." : "Emergency stop. Tap to engage.")
    }
}

#Preview {
    HStack(spacing: 20) {
        EStopButton(viewModel: SimulatorViewModel())
        let vm = SimulatorViewModel()
        EStopButton(viewModel: {
            vm.isEStopPressed = true
            return vm
        }())
    }
    .padding()
    .background(Color.pendantBody)
}
