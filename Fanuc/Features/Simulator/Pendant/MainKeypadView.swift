import SwiftUI

/// Integrated main keypad grid matching the real Fanuc R-30iB teach pendant layout.
/// 8 columns × 8 rows:
///   Col:  1       2       3       4       5       6       7       8
///   R1:   [   ]   [↑]     [   ]   GROUP   [   ]   [   ]   •PWR    •FLT
///   R2:   [←]     [ctr]   [→]     [   ]   HOLD    [   ]   −X/J1   +X/J1
///   R3:   RESET   [↓]     BKSP    ITEM    ENTER   FWD     −Y/J2   +Y/J2
///   R4:   7       8       9       [   ]   [   ]   BWD     −Z/J3   +Z/J3
///   R5:   4       5       6       [   ]   [   ]   [   ]   −W/J4   +W/J4
///   R6:   1       2       3       [   ]   COORD   [   ]   −P/J5   +P/J5
///   R7:   .       0       −       [   ]   +%      [   ]   −R/J6   +R/J6
///   R8:   POSN    I/O     STEP    HOME    −%      [   ]   [   ]   [   ]
struct MainKeypadView: View {
    var viewModel: SimulatorViewModel

    private let sp: CGFloat = 3
    private let kh: CGFloat = 32
    private let worldLabels = ["X", "Y", "Z", "W", "P", "R"]

    var body: some View {
        Grid(horizontalSpacing: sp, verticalSpacing: sp) {
            row1_NavTop
            row2_NavMid
            row3_ResetRow
            row4_Num789
            row5_Num456
            row6_Num123
            row7_Num0
            row8_Bottom
        }
    }

    // MARK: - Training Mode Helper

    private func trainOrDo(_ id: PendantButtonID, action: @escaping () -> Void) {
        if viewModel.isTrainingMode {
            viewModel.showButtonInfo(id)
        } else {
            action()
        }
    }

    // MARK: - Row 1: [empty] ↑ [empty] | GROUP | [empty] [empty] | POWER FAULT

    private var row1_NavTop: some View {
        GridRow {
            blank
            arrowBtn("chevron.up") { trainOrDo(.arrowUp) { viewModel.navigateUp() } }
            blank
            blueBtn("GROUP") { trainOrDo(.group) { } }
            blank
            blank
            ledView("PWR",
                     on: viewModel.isServoOn && !viewModel.isEStopPressed,
                     color: .safetyGreen, id: .powerLED)
            ledView("FLT",
                     on: viewModel.isFaulted || viewModel.isEStopPressed,
                     color: .safetyRed, id: .faultLED)
        }
    }

    // MARK: - Row 2: ← [center] → | [empty] | HOLD | [empty] | −X/J1 +X/J1

    private var row2_NavMid: some View {
        GridRow {
            arrowBtn("chevron.left") { trainOrDo(.arrowLeft) { viewModel.navigateLeft() } }
            grayBtn("") { }
            arrowBtn("chevron.right") { trainOrDo(.arrowRight) { viewModel.navigateRight() } }
            blank
            amberBtn("HOLD") {
                trainOrDo(.hold) {
                    if viewModel.isProgramRunning { viewModel.pauseProgram() }
                }
            }
            blank
            jogCell(axis: 0, direction: .negative)
            jogCell(axis: 0, direction: .positive)
        }
    }

    // MARK: - Row 3: RESET ↓ BKSP | ITEM | ENTER | FWD | −Y/J2 +Y/J2

    private var row3_ResetRow: some View {
        GridRow {
            redBtn("RESET") { trainOrDo(.reset) { viewModel.clearFault() } }
            arrowBtn("chevron.down") { trainOrDo(.arrowDown) { viewModel.navigateDown() } }
            beigeBtn("BKSP") { trainOrDo(.backspace) { viewModel.clearLastInput() } }
            blueBtn("ITEM") { trainOrDo(.item) { viewModel.jumpToItem() } }
            grayBtn("ENTER") {
                trainOrDo(.enter) {
                    viewModel.selectMenuItem()
                    viewModel.clearInput()
                }
            }
            greenBtn("FWD") {
                trainOrDo(.fwd) {
                    if viewModel.isShiftActive && !viewModel.isProgramRunning {
                        viewModel.runProgram()
                        viewModel.isShiftActive = false
                    } else if viewModel.isProgramRunning {
                        viewModel.pauseProgram()
                    } else {
                        viewModel.stepForward()
                    }
                }
            }
            jogCell(axis: 1, direction: .negative)
            jogCell(axis: 1, direction: .positive)
        }
    }

    // MARK: - Row 4: 7 8 9 | [empty] [empty] | BWD | −Z/J3 +Z/J3

    private var row4_Num789: some View {
        GridRow {
            numBtn("7")
            numBtn("8")
            numBtn("9")
            blank
            blank
            greenBtn("BWD") { trainOrDo(.bwd) { viewModel.stepBackward() } }
            jogCell(axis: 2, direction: .negative)
            jogCell(axis: 2, direction: .positive)
        }
    }

    // MARK: - Row 5: 4 5 6 | [empty] [empty] [empty] | −W/J4 +W/J4

    private var row5_Num456: some View {
        GridRow {
            numBtn("4")
            numBtn("5")
            numBtn("6")
            blank
            blank
            blank
            jogCell(axis: 3, direction: .negative)
            jogCell(axis: 3, direction: .positive)
        }
    }

    // MARK: - Row 6: 1 2 3 | [empty] | COORD | [empty] | −P/J5 +P/J5

    private var row6_Num123: some View {
        GridRow {
            numBtn("1")
            numBtn("2")
            numBtn("3")
            blank
            blueBtn("COORD") { trainOrDo(.coord) { viewModel.cycleCoordinateFrame() } }
            blank
            jogCell(axis: 4, direction: .negative)
            jogCell(axis: 4, direction: .positive)
        }
    }

    // MARK: - Row 7: . 0 − | [empty] | +% | [empty] | −R/J6 +R/J6

    private var row7_Num0: some View {
        GridRow {
            numBtn(".")
            numBtn("0")
            numBtn("\u{2212}")
            blank
            blueBtn("+%") { trainOrDo(.speedUp) { viewModel.incrementSpeed() } }
            blank
            jogCell(axis: 5, direction: .negative)
            jogCell(axis: 5, direction: .positive)
        }
    }

    // MARK: - Row 8: POSN I/O STEP HOME −% [empty] [empty] [empty]

    private var row8_Bottom: some View {
        GridRow {
            blueBtn("POSN") { trainOrDo(.posn) { viewModel.showPositionDisplay() } }
            blueBtn("I/O") { trainOrDo(.io) { viewModel.showIOScreen() } }
            blueBtn("STEP", isActive: viewModel.isStepMode) { trainOrDo(.step) { viewModel.isStepMode.toggle() } }
            grayBtn("HOME") { trainOrDo(.home) { viewModel.resetToHome() } }
            blueBtn("\u{2212}%") { trainOrDo(.speedDown) { viewModel.decrementSpeed() } }
            blank
            blank
            blank
        }
    }

    // MARK: - Blank Cell

    private var blank: some View {
        Color.clear
            .frame(maxWidth: .infinity)
            .frame(height: kh)
    }

    // MARK: - Arrow Button

    private func arrowBtn(_ icon: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: kh)
                .background(keyBG(.pendantBlue))
                .overlay(keyStroke)
        }
    }

    // MARK: - Colored Key Helpers

    private func blueBtn(_ label: String, isActive: Bool = false, action: @escaping () -> Void) -> some View {
        colorBtn(label, color: isActive ? .fanucYellow : .pendantBlue,
                 textColor: isActive ? .black : .white, action: action)
    }

    private func greenBtn(_ label: String, action: @escaping () -> Void) -> some View {
        colorBtn(label, color: .pendantGreen, textColor: .white, action: action)
    }

    private func redBtn(_ label: String, action: @escaping () -> Void) -> some View {
        colorBtn(label, color: .safetyRed, textColor: .white, action: action)
    }

    private func amberBtn(_ label: String, action: @escaping () -> Void) -> some View {
        colorBtn(label, color: Color(red: 0.55, green: 0.48, blue: 0.08),
                 textColor: .white, action: action)
    }

    private func grayBtn(_ label: String, action: @escaping () -> Void) -> some View {
        colorBtn(label, color: Color(white: 0.22), textColor: .white, action: action)
    }

    private func beigeBtn(_ label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: 8, weight: .bold))
                .foregroundStyle(Color(white: 0.15))
                .lineLimit(1)
                .minimumScaleFactor(0.6)
                .frame(maxWidth: .infinity)
                .frame(height: kh)
                .background(keyBG(.pendantBeige))
                .overlay(keyStroke)
        }
    }

    // MARK: - Generic Colored Key

    private func colorBtn(_ label: String, color: Color, textColor: Color,
                          action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: 8, weight: .bold))
                .foregroundStyle(textColor)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
                .frame(maxWidth: .infinity)
                .frame(height: kh)
                .background(keyBG(color))
                .overlay(keyStroke)
        }
    }

    // MARK: - Numeric Key

    private func numBtn(_ key: String) -> some View {
        Button {
            if viewModel.isTrainingMode {
                let id: PendantButtonID = key == "." ? .numDot : key == "\u{2212}" ? .numMinus : .num0
                viewModel.showButtonInfo(id)
            } else {
                let inputChar = key == "\u{2212}" ? "-" : key
                viewModel.appendToInput(inputChar)
            }
        } label: {
            Text(key)
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(Color(white: 0.15))
                .frame(maxWidth: .infinity)
                .frame(height: kh)
                .background(keyBG(.pendantBeige))
                .overlay(keyStroke)
        }
    }

    // MARK: - LED Indicator

    private func ledView(_ label: String, on: Bool, color: Color, id: PendantButtonID) -> some View {
        VStack(spacing: 2) {
            Circle()
                .fill(on ? color : color.opacity(0.15))
                .frame(width: 10, height: 10)
                .overlay(Circle().stroke(color.opacity(0.3), lineWidth: 0.5))
                .shadow(color: on ? color.opacity(0.6) : .clear, radius: 4)
            Text(label)
                .font(.system(size: 6, weight: .medium, design: .monospaced))
                .foregroundStyle(.white.opacity(0.5))
        }
        .frame(maxWidth: .infinity)
        .frame(height: kh)
        .onTapGesture {
            if viewModel.isTrainingMode {
                viewModel.showButtonInfo(id)
            }
        }
    }

    // MARK: - Jog Cell (press-and-hold)

    private static let jogPlusIDs: [PendantButtonID] = [.jogXJ1Plus, .jogYJ2Plus, .jogZJ3Plus, .jogWJ4Plus, .jogPJ5Plus, .jogRJ6Plus]
    private static let jogMinusIDs: [PendantButtonID] = [.jogXJ1Minus, .jogYJ2Minus, .jogZJ3Minus, .jogWJ4Minus, .jogPJ5Minus, .jogRJ6Minus]

    @ViewBuilder
    private func jogCell(axis: Int, direction: SimulatorViewModel.JogDirection) -> some View {
        if axis < viewModel.config.axisCount {
            let sign = direction == .positive ? "+" : "\u{2212}"
            let wLabel = worldLabels[axis]
            let jLabel = "J\(axis + 1)"
            let btnID = direction == .positive ? Self.jogPlusIDs[axis] : Self.jogMinusIDs[axis]
            JogGridKey(
                topLabel: "\(sign)\(wLabel)",
                bottomLabel: "(\(jLabel))",
                axis: axis,
                direction: direction,
                viewModel: viewModel,
                height: kh,
                buttonID: btnID
            )
        } else {
            blank
        }
    }

    // MARK: - Key Background

    private func keyBG(_ color: Color) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 4)
                .fill(Color.black.opacity(0.4))
                .offset(y: 1.5)
            RoundedRectangle(cornerRadius: 4)
                .fill(
                    LinearGradient(
                        colors: [color.opacity(1.1), color, color.opacity(0.8)],
                        startPoint: .top, endPoint: .bottom
                    )
                )
            RoundedRectangle(cornerRadius: 4)
                .fill(
                    LinearGradient(
                        colors: [.white.opacity(0.15), .clear],
                        startPoint: .top, endPoint: .center
                    )
                )
        }
    }

    private var keyStroke: some View {
        RoundedRectangle(cornerRadius: 4)
            .stroke(Color.black.opacity(0.3), lineWidth: 0.5)
    }
}

// MARK: - Jog Grid Key (press-and-hold with dual label)

private struct JogGridKey: View {
    let topLabel: String
    let bottomLabel: String
    let axis: Int
    let direction: SimulatorViewModel.JogDirection
    var viewModel: SimulatorViewModel
    let height: CGFloat
    let buttonID: PendantButtonID

    @State private var isPressed = false

    var body: some View {
        VStack(spacing: 0) {
            Text(topLabel)
                .font(.system(size: 9, weight: .bold))
                .foregroundStyle(isPressed ? .black : .white)
            Text(bottomLabel)
                .font(.system(size: 7, weight: .medium))
                .foregroundStyle(isPressed ? .black.opacity(0.6) : .white.opacity(0.5))
        }
        .frame(maxWidth: .infinity)
        .frame(height: height)
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.black.opacity(0.4))
                    .offset(y: isPressed ? 0.5 : 1.5)
                RoundedRectangle(cornerRadius: 4)
                    .fill(
                        isPressed
                            ? LinearGradient(
                                colors: [.fanucYellow, .fanucYellow.opacity(0.85)],
                                startPoint: .top, endPoint: .bottom)
                            : LinearGradient(
                                colors: [Color(white: 0.26), Color(white: 0.17)],
                                startPoint: .top, endPoint: .bottom)
                    )
                if !isPressed {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(
                            LinearGradient(
                                colors: [.white.opacity(0.10), .clear],
                                startPoint: .top, endPoint: .center
                            )
                        )
                }
            }
        )
        .overlay(
            RoundedRectangle(cornerRadius: 4)
                .stroke(
                    isPressed ? Color.fanucYellow.opacity(0.4) : Color.black.opacity(0.3),
                    lineWidth: 0.5
                )
        )
        .offset(y: isPressed ? 0.5 : 0)
        .gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    if !isPressed {
                        isPressed = true
                        if viewModel.isTrainingMode {
                            viewModel.showButtonInfo(buttonID)
                        } else {
                            viewModel.startJogging(axis: axis, direction: direction)
                        }
                    }
                }
                .onEnded { _ in
                    isPressed = false
                    if !viewModel.isTrainingMode {
                        viewModel.stopJogging()
                    }
                }
        )
        .sensoryFeedback(.impact(flexibility: .rigid, intensity: 0.5), trigger: isPressed)
    }
}

#Preview {
    MainKeypadView(viewModel: SimulatorViewModel())
        .padding(10)
        .background(Color.pendantBody)
}
