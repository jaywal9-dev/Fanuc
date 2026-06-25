import SwiftUI

/// Numeric keypad (compact, beige keys matching real iPendant)
struct NumericKeypadView: View {
    var viewModel: SimulatorViewModel

    private let sp: CGFloat = 2
    private let keyH: CGFloat = 28

    private let keys: [[String]] = [
        ["7", "8", "9"],
        ["4", "5", "6"],
        ["1", "2", "3"],
        ["0", ".", "\u{2212}"]
    ]

    var body: some View {
        VStack(spacing: sp) {
            ForEach(keys, id: \.self) { row in
                HStack(spacing: sp) {
                    ForEach(row, id: \.self) { key in
                        NumericKey(key, height: keyH) {
                            let inputChar = key == "\u{2212}" ? "-" : key
                            viewModel.appendToInput(inputChar)
                        }
                    }
                }
            }

            // BACK SPACE
            Button {
                viewModel.clearLastInput()
            } label: {
                HStack(spacing: 2) {
                    Image(systemName: "delete.left")
                        .font(.system(size: 8, weight: .bold))
                    Text("BKSP")
                        .font(.system(size: 7, weight: .bold))
                }
                .foregroundStyle(Color(white: 0.15))
                .frame(maxWidth: .infinity)
                .frame(height: 22)
                .background(
                    ZStack {
                        RoundedRectangle(cornerRadius: 3)
                            .fill(Color.black.opacity(0.3))
                            .offset(y: 1)
                        RoundedRectangle(cornerRadius: 3)
                            .fill(
                                LinearGradient(
                                    colors: [Color.pendantBeige.opacity(0.9), Color.pendantBeige.opacity(0.7)],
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
            .accessibilityLabel("Backspace")
        }
    }
}

#Preview {
    NumericKeypadView(viewModel: SimulatorViewModel())
        .frame(width: 120)
        .padding()
        .background(Color.pendantBody)
}
