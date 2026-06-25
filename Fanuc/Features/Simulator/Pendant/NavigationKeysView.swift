import SwiftUI

/// Arrow key navigation cluster + ENTER (compact, matching real iPendant)
struct NavigationKeysView: View {
    var viewModel: SimulatorViewModel

    private let ks: CGFloat = 28

    var body: some View {
        VStack(spacing: 2) {
            // Up
            HStack {
                Spacer()
                ArrowKey("chevron.up", size: ks) { viewModel.navigateUp() }
                Spacer()
            }

            // Left Down Right
            HStack(spacing: 2) {
                ArrowKey("chevron.left", size: ks) { viewModel.navigateLeft() }
                ArrowKey("chevron.down", size: ks) { viewModel.navigateDown() }
                ArrowKey("chevron.right", size: ks) { viewModel.navigateRight() }
            }

            // ENTER below arrows
            Button {
                viewModel.selectMenuItem()
                viewModel.clearInput()
            } label: {
                Text("ENTER")
                    .font(.system(size: 7, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: ks * 3 + 4, height: 22)
                    .background(
                        ZStack {
                            RoundedRectangle(cornerRadius: 3)
                                .fill(Color.black.opacity(0.4))
                                .offset(y: 1)
                            RoundedRectangle(cornerRadius: 3)
                                .fill(
                                    LinearGradient(
                                        colors: [Color(white: 0.26), Color(white: 0.16)],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                        }
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 3)
                            .stroke(Color.black.opacity(0.3), lineWidth: 0.5)
                    )
            }
            .accessibilityLabel("Enter")
        }
    }
}

#Preview {
    NavigationKeysView(viewModel: SimulatorViewModel())
        .padding()
        .background(Color.pendantBody)
}
