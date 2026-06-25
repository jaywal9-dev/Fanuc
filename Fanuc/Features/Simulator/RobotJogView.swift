import SwiftUI

/// Dedicated Robot tab: shows the robot arm visualization and compact jog controls
/// on a single screen without scrolling, so the user can see the arm move in real time.
struct RobotJogView: View {
    var viewModel: SimulatorViewModel

    private let bgColor = Color(white: 0.04)

    var body: some View {
        VStack(spacing: 0) {
            // Robot arm fills top of screen, header overlaid on top
            ZStack(alignment: .top) {
                RobotArmCanvasView(viewModel: viewModel)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

                // Header row overlaid on the 3D scene
                HStack {
                    Spacer()
                    Text("Robot")
                        .font(.headline)
                        .foregroundStyle(.white)
                    Spacer()
                }
                .overlay(alignment: .trailing) {
                    Button {
                        viewModel.resetToHome()
                    } label: {
                        Image(systemName: "house")
                            .foregroundStyle(.fanucYellow)
                    }
                    .padding(.trailing, 16)
                }
                .padding(.bottom, 6)
                .safeAreaPadding(.top)
            }

            // Status bar
            statusBar
                .padding(.horizontal, 12)
                .padding(.vertical, 4)
                .background(bgColor)

            Divider().background(Color.white.opacity(0.1))

            // Jog controls — compact at bottom
            jogControls
                .padding(.horizontal, 12)
                .padding(.top, 6)
                .padding(.bottom, 4)
                .background(bgColor)
        }
        .background(bgColor)
        .ignoresSafeArea(edges: .top)
        .navigationBarHidden(true)
        .toolbarBackground(.visible, for: .tabBar)
    }

    // MARK: - Status Bar

    private var statusBar: some View {
        HStack {
            Text(viewModel.coordinateFrame.displayName)
                .font(.system(.caption, design: .monospaced).bold())
                .foregroundStyle(.black)
                .padding(.horizontal, 8)
                .padding(.vertical, 3)
                .background(Color.fanucYellow, in: Capsule())

            Text("SPD: \(viewModel.speedOverride)%")
                .font(.system(.caption, design: .monospaced))
                .foregroundStyle(.secondary)

            Spacer()

            if viewModel.isEStopPressed {
                Text("E-STOP")
                    .font(.system(.caption2, design: .monospaced).bold())
                    .foregroundStyle(.safetyRed)
            } else if viewModel.isServoOn {
                HStack(spacing: 4) {
                    Circle().fill(Color.safetyGreen).frame(width: 6, height: 6)
                    Text("SERVO ON")
                        .font(.system(.caption2, design: .monospaced))
                        .foregroundStyle(.safetyGreen)
                }
            } else {
                HStack(spacing: 4) {
                    Circle().fill(Color.safetyRed).frame(width: 6, height: 6)
                    Text("SERVO OFF")
                        .font(.system(.caption2, design: .monospaced))
                        .foregroundStyle(.safetyRed)
                }
            }
        }
    }

    // MARK: - Jog Controls

    private var jogControls: some View {
        VStack(spacing: 10) {
            // 2-column jog grid
            jogGrid

            // Speed control
            speedBar

            // Coordinate frame toggle
            Button {
                viewModel.cycleCoordinateFrame()
            } label: {
                Text("COORD: \(viewModel.coordinateFrame.displayName)")
                    .font(.system(.caption, design: .monospaced).bold())
                    .foregroundStyle(.fanucYellow)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    .background(Color.fanucYellow.opacity(0.12), in: RoundedRectangle(cornerRadius: 8))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.fanucYellow.opacity(0.25), lineWidth: 1))
            }
        }
    }

    private var jogGrid: some View {
        let halfCount = viewModel.config.axisCount / 2
        return HStack(alignment: .top, spacing: 16) {
            // Left column: J1-J3
            VStack(spacing: 6) {
                ForEach(0..<halfCount, id: \.self) { index in
                    jogRow(index: index)
                }
            }
            // Right column: J4-J6
            VStack(spacing: 6) {
                ForEach(halfCount..<viewModel.config.axisCount, id: \.self) { index in
                    jogRow(index: index)
                }
            }
        }
    }

    private func jogRow(index: Int) -> some View {
        HStack(spacing: 6) {
            Text(viewModel.displayLabels[index])
                .font(.system(.caption, design: .monospaced).bold())
                .foregroundStyle(viewModel.activeJogAxis == index ? .fanucYellow : .white)
                .frame(width: 24, alignment: .trailing)

            compactJogButton(axis: index, direction: .positive, label: "+")
            compactJogButton(axis: index, direction: .negative, label: "\u{2212}")

            Text(String(format: "%6.1f", viewModel.displayValues[index]))
                .font(.system(.caption2, design: .monospaced))
                .foregroundStyle(viewModel.activeJogAxis == index ? .fanucYellow : .white.opacity(0.6))
                .frame(width: 48, alignment: .trailing)
        }
    }

    private func compactJogButton(axis: Int, direction: SimulatorViewModel.JogDirection, label: String) -> some View {
        CompactJogButton(label: label, axis: axis, direction: direction, viewModel: viewModel)
    }

    private var speedBar: some View {
        HStack(spacing: 8) {
            Button {
                viewModel.decrementSpeed()
            } label: {
                Text("SPD\u{2212}")
                    .font(.system(.caption2, design: .monospaced).bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.pendantGray, in: RoundedRectangle(cornerRadius: 6))
            }

            GeometryReader { barGeo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.white.opacity(0.1))
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.fanucYellow)
                        .frame(width: barGeo.size.width * CGFloat(viewModel.speedOverride) / 100.0)
                }
            }
            .frame(height: 10)

            Button {
                viewModel.incrementSpeed()
            } label: {
                Text("SPD+")
                    .font(.system(.caption2, design: .monospaced).bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.pendantGray, in: RoundedRectangle(cornerRadius: 6))
            }
        }
    }
}

// MARK: - Compact Jog Button

/// Smaller jog button for the Robot tab's 2-column layout
private struct CompactJogButton: View {
    let label: String
    let axis: Int
    let direction: SimulatorViewModel.JogDirection
    var viewModel: SimulatorViewModel

    @State private var isPressed = false

    var body: some View {
        Text(label)
            .font(.system(.caption, design: .monospaced).bold())
            .foregroundStyle(isPressed ? .black : .white)
            .frame(width: 36, height: 32)
            .background(isPressed ? Color.fanucYellow : Color.pendantGray)
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .overlay(
                RoundedRectangle(cornerRadius: 6)
                    .stroke(Color.fanucYellow.opacity(0.3), lineWidth: 1)
            )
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
    }
}

// MARK: - Previews

#Preview("iPhone") {
    NavigationStack {
        RobotJogView(viewModel: SimulatorViewModel())
    }
}

#Preview("Jogging") {
    let vm = SimulatorViewModel()
    vm.jointValues[1] = 30
    vm.jointValues[2] = -20
    return NavigationStack {
        RobotJogView(viewModel: vm)
    }
}
