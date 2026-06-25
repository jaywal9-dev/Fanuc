import SwiftUI

/// Compact inline speed override display
struct SpeedOverrideView: View {
    var viewModel: SimulatorViewModel

    var body: some View {
        HStack(spacing: 4) {
            Text("SPD")
                .font(.system(size: 7, weight: .bold, design: .monospaced))
                .foregroundStyle(.white.opacity(0.4))
            Text("\(viewModel.speedOverride)%")
                .font(.system(size: 11, weight: .bold, design: .monospaced))
                .foregroundStyle(.fanucYellow)
                .frame(width: 36)

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color(white: 0.12))
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.fanucYellow)
                        .frame(width: geo.size.width * CGFloat(viewModel.speedOverride) / 100)
                }
            }
            .frame(height: 6)

            HStack(spacing: 2) {
                ForEach([5, 10, 50, 100], id: \.self) { speed in
                    Button {
                        viewModel.setSpeed(speed)
                    } label: {
                        Text("\(speed)")
                            .font(.system(size: 7, weight: .bold, design: .monospaced))
                            .foregroundStyle(viewModel.speedOverride == speed ? .black : .white.opacity(0.5))
                            .frame(width: 24, height: 18)
                            .background(
                                RoundedRectangle(cornerRadius: 2)
                                    .fill(viewModel.speedOverride == speed ? Color.fanucYellow : Color(white: 0.15))
                            )
                    }
                    .accessibilityLabel("Set speed to \(speed) percent")
                }
            }
        }
        .padding(.horizontal, 6)
        .padding(.vertical, 4)
        .background(
            RoundedRectangle(cornerRadius: 4)
                .fill(Color(white: 0.08))
                .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.white.opacity(0.05), lineWidth: 0.5))
        )
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Speed override \(viewModel.speedOverride) percent")
    }
}

#Preview {
    SpeedOverrideView(viewModel: SimulatorViewModel())
        .padding()
        .background(Color.pendantBody)
}
