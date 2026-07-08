import SwiftUI

struct SimulatorView: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Bindable var viewModel: SimulatorViewModel
    @State private var showWeldScheduleEditor = false
    @AppStorage("hasSeenTrainingModeTip") private var hasSeenTrainingModeTip = false
    @State private var showTrainingTip = false

    var body: some View {
        Group {
            if horizontalSizeClass == .regular {
                // iPad: full-screen pendant scaled to fit
                GeometryReader { geometry in
                    let scale = iPadPendantScale(for: geometry.size)

                    pendantContent
                        .frame(width: 400)
                        .fixedSize(horizontal: false, vertical: true)
                        .scaleEffect(scale, anchor: .top)
                        .frame(width: geometry.size.width,
                               height: geometry.size.height,
                               alignment: .top)
                        .clipped()
                }
            } else {
                // iPhone: stacked, scrollable
                ScrollView {
                    VStack(spacing: 8) {
                        RobotPositionView(viewModel: viewModel)

                        if viewModel.activeWeldPhase != .idle {
                            LCDWeldStatusScreen(viewModel: viewModel)
                                .padding()
                                .background(.black)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                                .padding(.horizontal)
                        }

                        pendantContent
                            .padding(.horizontal)
                    }
                    .padding(.bottom, 20)
                }
            }
        }
        .navigationTitle("Teach Pendant")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                HStack(spacing: 8) {
                    Button {
                        viewModel.isTrainingMode.toggle()
                        if showTrainingTip {
                            withAnimation(.easeOut(duration: 0.2)) {
                                showTrainingTip = false
                                hasSeenTrainingModeTip = true
                            }
                        }
                    } label: {
                        Label("Training Mode",
                              systemImage: viewModel.isTrainingMode ? "graduationcap.fill" : "graduationcap")
                    }
                    .tint(viewModel.isTrainingMode ? .fanucYellow : .secondary)
                }
            }

            ToolbarItem(placement: .principal) {
                Picker("Pendant Style", selection: $viewModel.useClassicPendant) {
                    Text("R-30iA").tag(false)
                    Text("R-30iB").tag(true)
                }
                .pickerStyle(.segmented)
                .frame(width: 160)
            }

            ToolbarItem(placement: .primaryAction) {
                Menu {
                    Button {
                        showWeldScheduleEditor = true
                    } label: {
                        Label("Weld Schedules", systemImage: "flame")
                    }

                    Button {
                        viewModel.showSelect()
                    } label: {
                        Label("Programs", systemImage: "doc.text")
                    }

                    Divider()

                    Button {
                        viewModel.resetToHome()
                    } label: {
                        Label("Home Position", systemImage: "house")
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                }
            }
        }
        .alert(viewModel.trainingPopupTitle, isPresented: $viewModel.showTrainingPopup) {
            Button("OK") { }
        } message: {
            Text(viewModel.trainingPopupDescription)
        }
        .sheet(isPresented: $showWeldScheduleEditor) {
            WeldScheduleEditorView(viewModel: viewModel)
        }
        .toolbarBackground(.visible, for: .tabBar)
        .overlay(alignment: .topLeading) {
            if showTrainingTip {
                TrainingModeTipBubble {
                    withAnimation(.easeOut(duration: 0.2)) {
                        showTrainingTip = false
                        hasSeenTrainingModeTip = true
                    }
                }
                .padding(.top, 4)
                .padding(.leading, 8)
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .onAppear {
            if !hasSeenTrainingModeTip {
                withAnimation(.easeIn(duration: 0.3).delay(0.8)) {
                    showTrainingTip = true
                }
            }
        }
        .onDisappear {
            showTrainingTip = false
            viewModel.stopJogging()
        }
    }

    private func iPadPendantScale(for size: CGSize) -> CGFloat {
        let pendantWidth: CGFloat = 400
        let pendantHeight: CGFloat = 840
        let availableWidth = size.width - 32
        let availableHeight = size.height - 16
        let scaleX = availableWidth / pendantWidth
        let scaleY = availableHeight / pendantHeight
        return min(scaleX, scaleY)
    }

    @ViewBuilder
    private var pendantContent: some View {
        if viewModel.useClassicPendant {
            ClassicPendantView(viewModel: viewModel)
        } else {
            PendantView(viewModel: viewModel)
        }
    }
}

// MARK: - Training Mode Tip Bubble

private struct TrainingModeTipBubble: View {
    var onDismiss: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Arrow pointing up-left toward the toolbar button
            HStack {
                Image(systemName: "arrowtriangle.up.fill")
                    .font(.system(size: 14))
                    .foregroundStyle(.fanucYellow)
                    .padding(.leading, 16)
                Spacer()
            }
            .offset(y: 1)

            HStack(alignment: .top, spacing: 10) {
                Image(systemName: "graduationcap.fill")
                    .font(.system(size: 22))
                    .foregroundStyle(.fanucYellow)

                VStack(alignment: .leading, spacing: 4) {
                    Text("New to the pendant?")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(.white)

                    Text("Tap the ")
                        .font(.system(size: 12))
                        .foregroundStyle(.white.opacity(0.8))
                    +
                    Text(Image(systemName: "graduationcap"))
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(.fanucYellow)
                    +
                    Text(" button in the toolbar to enable **Learning Mode**. Then tap any button on the pendant to see what it does!")
                        .font(.system(size: 12))
                        .foregroundStyle(.white.opacity(0.8))
                }

                Button {
                    onDismiss()
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 18))
                        .foregroundStyle(.white.opacity(0.5))
                }
            }
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(white: 0.15))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.fanucYellow.opacity(0.5), lineWidth: 1)
                    )
                    .shadow(color: .black.opacity(0.4), radius: 8, y: 4)
            )
        }
        .frame(maxWidth: 320)
    }
}

#Preview("iPhone") {
    NavigationStack {
        SimulatorView(viewModel: SimulatorViewModel())
    }
}

#Preview("iPad") {
    NavigationStack {
        SimulatorView(viewModel: SimulatorViewModel())
    }
}
