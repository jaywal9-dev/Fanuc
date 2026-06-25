import SwiftUI

struct JogButton: View {
    let label: String
    let axis: Int
    let direction: SimulatorViewModel.JogDirection
    var viewModel: SimulatorViewModel

    @State private var isPressed = false

    var body: some View {
        Text(label)
            .font(.system(size: 14, weight: .bold, design: .monospaced))
            .foregroundStyle(isPressed ? .black : .white)
            .frame(width: 34, height: 30)
            .background(
                ZStack {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.black.opacity(0.4))
                        .offset(y: isPressed ? 0.5 : 1)

                    RoundedRectangle(cornerRadius: 4)
                        .fill(
                            isPressed
                                ? LinearGradient(colors: [.fanucYellow, .fanucYellow.opacity(0.85)], startPoint: .top, endPoint: .bottom)
                                : LinearGradient(colors: [Color(white: 0.26), Color(white: 0.17)], startPoint: .top, endPoint: .bottom)
                        )

                    if !isPressed {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(
                                LinearGradient(colors: [.white.opacity(0.10), .clear], startPoint: .top, endPoint: .center)
                            )
                    }
                }
            )
            .overlay(
                RoundedRectangle(cornerRadius: 4)
                    .stroke(isPressed ? Color.fanucYellow.opacity(0.4) : Color.black.opacity(0.3), lineWidth: 0.5)
            )
            .offset(y: isPressed ? 0.5 : 0)
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { _ in
                        if !isPressed {
                            isPressed = true
                            viewModel.startJogging(axis: axis, direction: direction)
                        }
                    }
                    .onEnded { _ in
                        isPressed = false
                        viewModel.stopJogging()
                    }
            )
            .sensoryFeedback(.impact(flexibility: .rigid, intensity: 0.5), trigger: isPressed)
            .accessibilityLabel("Jog \(viewModel.displayLabels[axis]) \(direction == .positive ? "positive" : "negative")")
    }
}

#Preview {
    let vm = SimulatorViewModel()
    HStack {
        JogButton(label: "+", axis: 0, direction: .positive, viewModel: vm)
        JogButton(label: "\u{2212}", axis: 0, direction: .negative, viewModel: vm)
    }
    .padding()
    .background(Color.pendantBody)
}
