import SwiftUI

/// Classic Fanuc R-30iA teach pendant — exact physical layout from the real pendant.
/// Same visual style as iPendant but with the classic button formation:
/// - System keys: SHIFT | FCTN | DATA | TEACH | EDIT | SELECT | MENU | SHIFT
/// - 9-column main grid with 8-axis jog, welding keys, and all utility buttons
struct ClassicPendantView: View {
    @Bindable var viewModel: SimulatorViewModel

    var body: some View {
        VStack(spacing: 0) {
            // MARK: - Header (same style as iPendant)
            HStack(alignment: .center) {
                EStopButton(viewModel: viewModel)
                Spacer()
                VStack(spacing: 1) {
                    Text("FANUC")
                        .font(.system(size: 10, weight: .heavy))
                        .foregroundStyle(.fanucYellow)
                        .tracking(1.5)
                    Text("R-30iA Mate")
                        .font(.system(size: 8, weight: .medium))
                        .foregroundStyle(.white.opacity(0.45))
                }
                Spacer()
                StatusIndicatorView(viewModel: viewModel)
            }
            .padding(.horizontal, 10)
            .padding(.top, 10)
            .padding(.bottom, 6)

            // MARK: - LCD Display
            PendantLCDView(viewModel: viewModel)
                .padding(.horizontal, 10)

            // Bezel
            bezelLine.padding(.top, 5).padding(.bottom, 4)

            // MARK: - Function Keys (same as iPendant)
            FunctionKeysView(viewModel: viewModel)
                .padding(.horizontal, 10)

            Text("TEACH")
                .font(.system(size: 7, weight: .heavy, design: .monospaced))
                .foregroundStyle(.white.opacity(0.3))
                .tracking(2)
                .padding(.vertical, 3)

            // MARK: - System Keys (classic order from photo)
            // Photo order: SHIFT | FCTN | DATA | TEACH | EDIT | SELECT | MENU | SHIFT
            classicSystemKeys
                .padding(.horizontal, 10)
                .padding(.bottom, 5)

            // MARK: - Main 9-Column Grid (exact photo layout)
            classicGrid
                .padding(.horizontal, 6)
                .padding(.bottom, 6)

            // Speed bar
            speedDisplay
                .padding(.horizontal, 10)
                .padding(.bottom, 6)

            // Hint
            if viewModel.isTrainingMode {
                HStack(spacing: 4) {
                    Image(systemName: "graduationcap.fill")
                    Text("TRAINING MODE - Tap any button to learn its function")
                }
                .font(.system(size: 8, weight: .bold))
                .foregroundStyle(.black)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .frame(maxWidth: .infinity)
                .background(.fanucYellow)
            } else {
                HStack(spacing: 3) {
                    Image(systemName: "info.circle")
                    Text("Classic R-30iA pendant. SHIFT+FWD runs program.")
                }
                .font(.system(size: 7))
                .foregroundStyle(.white.opacity(0.25))
                .padding(.horizontal, 10)
                .padding(.bottom, 10)
            }
        }
        .dynamicTypeSize(...DynamicTypeSize.large)
        .background(pendantBody)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(pendantBorder)
        .sheet(isPresented: $viewModel.showInstructionPicker) {
            InstructionPickerView(viewModel: viewModel)
        }
        .sheet(isPresented: $viewModel.showProgramNameInput) {
            ProgramNameInputView(viewModel: viewModel)
        }
    }

    // MARK: - System Keys (classic pendant order from photo)

    private let sysH: CGFloat = 26
    private let sysSp: CGFloat = 3

    private var classicSystemKeys: some View {
        HStack(spacing: sysSp) {
            sysKey("SHIFT", id: .shift, active: viewModel.isShiftActive) { viewModel.toggleShift() }
            sysKey("MENU", id: .menu) { viewModel.showMenu() }
            sysKey("SELECT", id: .select) { viewModel.showSelect() }
            sysKey("EDIT", id: .edit) { viewModel.showProgramEditor() }
            sysKey("DATA", id: .data) { viewModel.showDataTypeSelect() }
            sysKey("FCTN", id: .fctn) { viewModel.showFctnMenu() }
            sysKey("SHIFT", id: .shift, active: viewModel.isShiftActive) { viewModel.toggleShift() }
        }
    }

    private func sysKey(_ label: String, id: PendantButtonID, active: Bool = false, action: @escaping () -> Void) -> some View {
        PendantKey(label, color: .pendantBlue, fontSize: 8, height: sysH, isActive: active) {
            if viewModel.isTrainingMode { viewModel.showButtonInfo(id) } else { action() }
        }
    }

    // MARK: - Main Grid (9 columns × 8 rows — jog vertical on right, other buttons match photo)

    private let sp: CGFloat = 2
    private let kh: CGFloat = 44

    private var classicGrid: some View {
        Grid(horizontalSpacing: sp, verticalSpacing: sp) {
            gridRow1
            gridRow2
            gridRow3
            gridRow4
            gridRow5
            gridRow6
            gridRow7
            gridRow8
            gridRow9
        }
    }

    // MARK: Row 1: (i) PWR ↑ FLT [blank] [blank] STEP | −J1 +J1

    private var gridRow1: some View {
        GridRow {
            Button {
                if viewModel.isTrainingMode { viewModel.showButtonInfo(.diagHelp) }
            } label: {
                Image(systemName: "info.circle")
                    .font(.system(size: 20, weight: .light))
                    .foregroundStyle(.white.opacity(0.6))
                    .frame(maxWidth: .infinity).frame(height: kh)
                    .background(keyBG(Color(white: 0.22)))
                    .overlay(keyStroke)
            }
            ledView("PWR", on: viewModel.isServoOn && !viewModel.isEStopPressed,
                     color: .safetyGreen, id: .powerLED)
            arrowBtn("chevron.up") { tDo(.arrowUp) { viewModel.navigateUp() } }
            ledView("FLT", on: viewModel.isFaulted || viewModel.isEStopPressed,
                     color: .safetyRed, id: .faultLED)
            blank
            blank
            blueBtn("STEP", active: viewModel.isStepMode) { tDo(.step) { viewModel.isStepMode.toggle() } }
            jogKey("\u{2212}X", "(J1)", axis: 0, pos: false, id: .jogXJ1Minus)
            jogKey("+X", "(J1)", axis: 0, pos: true, id: .jogXJ1Plus)
        }
    }

    // MARK: Row 2: ← [blank] → [blank] [blank] [blank] HOLD | −J2 +J2

    private var gridRow2: some View {
        GridRow {
            blank
            arrowBtn("chevron.left") { tDo(.arrowLeft) { viewModel.navigateLeft() } }
            blank
            arrowBtn("chevron.right") { tDo(.arrowRight) { viewModel.navigateRight() } }
            blank
            blank
            amberBtn("HOLD") { tDo(.hold) { if viewModel.isProgramRunning { viewModel.pauseProgram() } } }
            jogKey("\u{2212}Y", "(J2)", axis: 1, pos: false, id: .jogYJ2Minus)
            jogKey("+Y", "(J2)", axis: 1, pos: true, id: .jogYJ2Plus)
        }
    }

    // MARK: Row 3: DISP [blank] ↓ [blank] [blank] [blank] FWD | −J3 +J3

    private var gridRow3: some View {
        GridRow {
            blueBtn("DISP") { tDo(.disp) { viewModel.cycleDisplay() } }
            blank
            arrowBtn("chevron.down") { tDo(.arrowDown) { viewModel.navigateDown() } }
            blank
            blank
            blank
            greenBtn("FWD") {
                tDo(.fwd) {
                    if viewModel.isShiftActive && !viewModel.isProgramRunning {
                        viewModel.runProgram(); viewModel.isShiftActive = false
                    } else if viewModel.isProgramRunning { viewModel.pauseProgram() }
                    else { viewModel.stepForward() }
                }
            }
            jogKey("\u{2212}Z", "(J3)", axis: 2, pos: false, id: .jogZJ3Minus)
            jogKey("+Z", "(J3)", axis: 2, pos: true, id: .jogZJ3Plus)
        }
    }

    // MARK: Row 4: RESET BKSP ITEM WELD_ENBL [blank] [blank] BWD | −J4 +J4

    private var gridRow4: some View {
        GridRow {
            redBtn("RESET") { tDo(.reset) { viewModel.clearFault() } }
            beigeBtn("BKSP") { tDo(.backspace) { viewModel.clearLastInput() } }
            blueBtn("ITEM") { tDo(.item) { viewModel.jumpToItem() } }
            blueBtn("WELD\nENBL", active: viewModel.isWeldEnabled) { tDo(.weldEnable) { viewModel.toggleWeldEnable() } }
            blank
            blank
            greenBtn("BWD") { tDo(.bwd) { viewModel.stepBackward() } }
            jogKey("\u{2212}W", "(J4)", axis: 3, pos: false, id: .jogWJ4Minus)
            jogKey("+W", "(J4)", axis: 3, pos: true, id: .jogWJ4Plus)
        }
    }

    // MARK: Row 5: 9 6 3 ENTER [blank] [blank] COORD | −J5 +J5

    private var gridRow5: some View {
        GridRow {
            numBtn("9")
            numBtn("6")
            numBtn("3")
            grayBtn("ENTER") { tDo(.enter) { viewModel.selectMenuItem(); viewModel.clearInput() } }
            blank
            blank
            blueBtn("COORD") { tDo(.coord) { viewModel.cycleCoordinateFrame() } }
            jogKey("\u{2212}P", "(J5)", axis: 4, pos: false, id: .jogPJ5Minus)
            jogKey("+P", "(J5)", axis: 4, pos: true, id: .jogPJ5Plus)
        }
    }

    // MARK: Row 6: 8 5 2 WIRE+ [blank] [blank] GROUP | −J6 +J6

    private var gridRow6: some View {
        GridRow {
            numBtn("8")
            numBtn("5")
            numBtn("2")
            blueBtn("WIRE\n+") { tDo(.wirePlus) { viewModel.startWireFeed(direction: .positive); DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { viewModel.stopWireFeed() } } }
            blank
            blank
            blueBtn("GROUP") { tDo(.group) { } }
            jogKey("\u{2212}R", "(J6)", axis: 5, pos: false, id: .jogRJ6Minus)
            jogKey("+R", "(J6)", axis: 5, pos: true, id: .jogRJ6Plus)
        }
    }

    // MARK: Row 7: 7 4 1 WIRE- [blank] [blank] +% | −J7 +J7

    private var gridRow7: some View {
        GridRow {
            numBtn("7")
            numBtn("4")
            numBtn("1")
            blueBtn("WIRE\n\u{2212}") { tDo(.wireMinus) { viewModel.startWireFeed(direction: .negative); DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { viewModel.stopWireFeed() } } }
            blank
            blank
            blueBtn("+%") { tDo(.speedUp) { viewModel.incrementSpeed() } }
            jogKey("\u{2212}", "(J7)", axis: 7, pos: false, id: .jogJ7Minus)
            jogKey("+", "(J7)", axis: 7, pos: true, id: .jogJ7Plus)
        }
    }

    // MARK: Row 8: 0 . − OTF [blank] [blank] -% | −J8 +J8

    private var gridRow8: some View {
        GridRow {
            numBtn("0")
            numBtn(".")
            numBtn("\u{2212}")
            blueBtn("OTF", active: viewModel.isOTFActive) { tDo(.otf) { viewModel.toggleOTF() } }
            blank
            blank
            blueBtn("-%") { tDo(.speedDown) { viewModel.decrementSpeed() } }
            jogKey("\u{2212}", "(J8)", axis: 8, pos: false, id: .jogJ8Minus)
            jogKey("+", "(J8)", axis: 8, pos: true, id: .jogJ8Plus)
        }
    }

    // MARK: Row 9: DIAG/HELP POSN I/O

    private var gridRow9: some View {
        GridRow {
            Button {
                tDo(.diagHelp) { viewModel.showDiagnostics() }
            } label: {
                VStack(spacing: 0) {
                    Text("DIAG")
                        .font(.system(size: 7, weight: .bold))
                    Text("HELP")
                        .font(.system(size: 6, weight: .medium))
                        .foregroundStyle(.white.opacity(0.7))
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity).frame(height: kh)
                .background(keyBG(.pendantBlue))
                .overlay(keyStroke)
            }
            blueBtn("POSN") { tDo(.posn) { viewModel.showPositionDisplay() } }
            blueBtn("I/O") { tDo(.io) { viewModel.showIOScreen() } }
            Button {
                tDo(.gas) { viewModel.startGasPurge(); DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { viewModel.stopGasPurge() } }
            } label: {
                VStack(spacing: 0) {
                    Text("GAS")
                        .font(.system(size: 7, weight: .bold))
                    Text("STATUS")
                        .font(.system(size: 6, weight: .medium))
                        .foregroundStyle(.white.opacity(0.7))
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity).frame(height: kh)
                .background(keyBG(Color(red: 0.25, green: 0.55, blue: 0.7)))
                .overlay(keyStroke)
            }
            blank
            blank
            blank
            blank
            blank
        }
    }

    // MARK: - Jog Key (press-and-hold)

    private func jogKey(_ top: String, _ bot: String, axis: Int, pos: Bool, id: PendantButtonID) -> some View {
        ClassicJogKey(
            topLabel: top, bottomLabel: bot,
            axis: axis, direction: pos ? .positive : .negative,
            viewModel: viewModel, height: kh, buttonID: id
        )
    }

    // MARK: - Key Builders

    private func tDo(_ id: PendantButtonID, action: @escaping () -> Void) {
        if viewModel.isTrainingMode { viewModel.showButtonInfo(id) } else { action() }
    }

    private var blank: some View {
        Color.clear.frame(maxWidth: .infinity).frame(height: kh)
    }

    private func arrowBtn(_ icon: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity).frame(height: kh)
                .background(keyBG(Color(white: 0.22)))
                .overlay(keyStroke)
        }
    }

    private func blueBtn(_ label: String, active: Bool = false, action: @escaping () -> Void) -> some View {
        colorBtn(label, color: active ? .fanucYellow : .pendantBlue,
                 textColor: active ? .black : .white, action: action)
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

    private func cyanBtn(_ label: String, action: @escaping () -> Void) -> some View {
        colorBtn(label, color: Color(red: 0.25, green: 0.55, blue: 0.7),
                 textColor: .white, action: action)
    }

    private func beigeBtn(_ label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: 8, weight: .bold))
                .foregroundStyle(Color(white: 0.15))
                .lineLimit(1).minimumScaleFactor(0.5)
                .frame(maxWidth: .infinity).frame(height: kh)
                .background(keyBG(.pendantBeige))
                .overlay(keyStroke)
        }
    }

    private func colorBtn(_ label: String, color: Color, textColor: Color,
                          action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: 7, weight: .bold))
                .foregroundStyle(textColor)
                .lineLimit(2).multilineTextAlignment(.center)
                .minimumScaleFactor(0.5)
                .frame(maxWidth: .infinity).frame(height: kh)
                .background(keyBG(color))
                .overlay(keyStroke)
        }
    }

    private func numBtn(_ key: String) -> some View {
        Button {
            if viewModel.isTrainingMode {
                let id: PendantButtonID = key == "." ? .numDot : key == "\u{2212}" ? .numMinus : .num0
                viewModel.showButtonInfo(id)
            } else {
                viewModel.appendToInput(key == "\u{2212}" ? "-" : key)
            }
        } label: {
            Text(key)
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(Color(white: 0.15))
                .frame(maxWidth: .infinity).frame(height: kh)
                .background(keyBG(.pendantBeige))
                .overlay(keyStroke)
        }
    }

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
        .frame(maxWidth: .infinity).frame(height: kh)
        .onTapGesture { if viewModel.isTrainingMode { viewModel.showButtonInfo(id) } }
    }

    // MARK: - Key Styling

    private func keyBG(_ color: Color) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 4)
                .fill(Color.black.opacity(0.4))
                .offset(y: 1.5)
            RoundedRectangle(cornerRadius: 4)
                .fill(LinearGradient(
                    colors: [color.opacity(1.1), color, color.opacity(0.8)],
                    startPoint: .top, endPoint: .bottom))
            RoundedRectangle(cornerRadius: 4)
                .fill(LinearGradient(
                    colors: [.white.opacity(0.15), .clear],
                    startPoint: .top, endPoint: .center))
        }
    }

    private var keyStroke: some View {
        RoundedRectangle(cornerRadius: 4)
            .stroke(Color.black.opacity(0.3), lineWidth: 0.5)
    }

    // MARK: - Pendant Styling

    private var speedDisplay: some View {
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
                    RoundedRectangle(cornerRadius: 2).fill(Color(white: 0.12))
                    RoundedRectangle(cornerRadius: 2).fill(Color.fanucYellow)
                        .frame(width: geo.size.width * CGFloat(viewModel.speedOverride) / 100)
                }
            }
            .frame(height: 6)
        }
        .padding(.horizontal, 6).padding(.vertical, 4)
        .background(
            RoundedRectangle(cornerRadius: 4).fill(Color(white: 0.08))
                .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.white.opacity(0.05), lineWidth: 0.5))
        )
    }

    private var bezelLine: some View {
        Rectangle()
            .fill(LinearGradient(
                colors: [Color(white: 0.12), Color(white: 0.28), Color(white: 0.32),
                         Color(white: 0.28), Color(white: 0.12)],
                startPoint: .leading, endPoint: .trailing))
            .frame(height: 1.5)
            .padding(.horizontal, 6)
    }

    private var pendantBody: some View {
        LinearGradient(
            colors: [Color(white: 0.13), Color(white: 0.10), Color(white: 0.09), Color(white: 0.10)],
            startPoint: .top, endPoint: .bottom)
    }

    private var pendantBorder: some View {
        RoundedRectangle(cornerRadius: 12)
            .stroke(LinearGradient(
                colors: [Color(white: 0.22), Color(white: 0.14), Color(white: 0.09)],
                startPoint: .top, endPoint: .bottom), lineWidth: 1.5)
    }
}

// MARK: - Classic Jog Key (press-and-hold with haptics)

private struct ClassicJogKey: View {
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
                .font(.system(size: 8, weight: .bold))
                .foregroundStyle(isPressed ? .black : .white)
            Text(bottomLabel)
                .font(.system(size: 6, weight: .medium))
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
                    .fill(isPressed
                        ? LinearGradient(colors: [.fanucYellow, .fanucYellow.opacity(0.85)],
                                         startPoint: .top, endPoint: .bottom)
                        : LinearGradient(colors: [Color(white: 0.26), Color(white: 0.17)],
                                         startPoint: .top, endPoint: .bottom))
                if !isPressed {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(LinearGradient(colors: [.white.opacity(0.10), .clear],
                                             startPoint: .top, endPoint: .center))
                }
            }
        )
        .overlay(
            RoundedRectangle(cornerRadius: 4)
                .stroke(isPressed ? Color.fanucYellow.opacity(0.4) : Color.black.opacity(0.3),
                        lineWidth: 0.5)
        )
        .offset(y: isPressed ? 0.5 : 0)
        .gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    if !isPressed {
                        isPressed = true
                        if viewModel.isTrainingMode {
                            viewModel.showButtonInfo(buttonID)
                        } else if axis < 6 {
                            viewModel.startJogging(axis: axis, direction: direction)
                        } else {
                            viewModel.startJoggingExtended(axis: axis, direction: direction)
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
    ScrollView {
        ClassicPendantView(viewModel: SimulatorViewModel())
            .padding()
    }
    .background(Color(.systemGroupedBackground))
}
