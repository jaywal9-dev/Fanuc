import SwiftUI

/// Horizontal function keys row matching real Fanuc iPendant:
/// PREV | F1 | F2 | F3 | F4 | F5 | NEXT
struct FunctionKeysView: View {
    var viewModel: SimulatorViewModel

    private let kh: CGFloat = 30
    private let sp: CGFloat = 2

    private static let fKeyIDs: [PendantButtonID] = [.f1, .f2, .f3, .f4, .f5]

    var body: some View {
        HStack(spacing: sp) {
            navButton("PREV", id: .prevPage) { viewModel.navigateUp() }
            ForEach(0..<5, id: \.self) { index in
                functionKey(index)
            }
            navButton("NEXT", id: .nextPage) { viewModel.navigateDown() }
        }
    }

    private func functionKey(_ index: Int) -> some View {
        let label = viewModel.functionKeyLabels[index]
        return Button {
            if viewModel.isTrainingMode {
                viewModel.showButtonInfo(Self.fKeyIDs[index])
            } else {
                viewModel.handleFunctionKey(index)
            }
        } label: {
            VStack(spacing: 0) {
                Text("F\(index + 1)")
                    .font(.system(size: 9, weight: .heavy))
                    .foregroundStyle(.white)
                if !label.isEmpty {
                    Text(label)
                        .font(.system(size: 6, weight: .bold))
                        .foregroundStyle(.lcdGreen)
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: kh)
            .background(fKeyBackground)
            .overlay(fKeyBorder)
        }
        .disabled(label.isEmpty)
        .accessibilityLabel(label.isEmpty ? "F\(index + 1)" : "F\(index + 1) \(label)")
    }

    private func navButton(_ label: String, id: PendantButtonID, action: @escaping () -> Void) -> some View {
        Button {
            if viewModel.isTrainingMode {
                viewModel.showButtonInfo(id)
            } else {
                action()
            }
        } label: {
            Text(label)
                .font(.system(size: 7, weight: .bold))
                .foregroundStyle(.white.opacity(0.7))
                .frame(maxWidth: .infinity)
                .frame(height: kh)
                .background(fKeyBackground)
                .overlay(fKeyBorder)
        }
        .accessibilityLabel(label)
    }

    private var fKeyBackground: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 3)
                .fill(Color.black.opacity(0.3))
                .offset(y: 1)
            RoundedRectangle(cornerRadius: 3)
                .fill(
                    LinearGradient(
                        colors: [Color(white: 0.24), Color(white: 0.16)],
                        startPoint: .top, endPoint: .bottom
                    )
                )
            RoundedRectangle(cornerRadius: 3)
                .fill(
                    LinearGradient(
                        colors: [.white.opacity(0.12), .clear],
                        startPoint: .top, endPoint: .center
                    )
                )
        }
    }

    private var fKeyBorder: some View {
        RoundedRectangle(cornerRadius: 3)
            .stroke(Color.white.opacity(0.08), lineWidth: 0.5)
    }
}

#Preview {
    FunctionKeysView(viewModel: SimulatorViewModel())
        .padding()
        .background(Color.pendantBody)
}
