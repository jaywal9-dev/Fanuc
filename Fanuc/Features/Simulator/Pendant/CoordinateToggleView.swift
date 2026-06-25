import SwiftUI

struct CoordinateToggleView: View {
    var viewModel: SimulatorViewModel

    var body: some View {
        HStack(spacing: 8) {
            ForEach(CoordinateFrame.allCases) { frame in
                Button {
                    viewModel.coordinateFrame = frame
                } label: {
                    Text(frame.displayName)
                        .font(.system(.caption, design: .monospaced).bold())
                        .foregroundStyle(viewModel.coordinateFrame == frame ? .black : .white)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(
                            viewModel.coordinateFrame == frame
                                ? Color.fanucYellow
                                : Color.pendantGray
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                        .overlay(
                            RoundedRectangle(cornerRadius: 6)
                                .stroke(Color.fanucYellow.opacity(0.3), lineWidth: 1)
                        )
                }
            }
        }
    }
}

#Preview {
    CoordinateToggleView(viewModel: SimulatorViewModel())
        .padding()
        .background(Color.pendantDark)
}
