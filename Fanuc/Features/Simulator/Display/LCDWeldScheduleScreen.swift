import SwiftUI

struct LCDWeldScheduleScreen: View {
    var viewModel: SimulatorViewModel

    private var schedule: WeldSchedule {
        guard viewModel.selectedWeldScheduleIndex < viewModel.weldSchedules.count else {
            return .defaultSchedule
        }
        return viewModel.weldSchedules[viewModel.selectedWeldScheduleIndex]
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            // Header
            HStack {
                Text("WELD SCHEDULE \(schedule.scheduleNumber)")
                    .font(.system(.caption, design: .monospaced).bold())
                    .foregroundStyle(.fanucYellow)
                Spacer()
                Text("F1:PREV F2:NEXT")
                    .font(.system(size: 7, design: .monospaced))
                    .foregroundStyle(.lcdGreen.opacity(0.5))
            }

            Divider()
                .background(Color.lcdGreen.opacity(0.3))

            // Scrollable field list
            ScrollViewReader { proxy in
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 2) {
                        sectionHeader("WELD PARAMETERS")
                        fieldRow(index: 0, label: "Name", value: schedule.name, unit: "")
                        fieldRow(index: 1, label: "WFS", value: fmt0(schedule.weldWireFeedSpeed), unit: "in/min")
                        fieldRow(index: 2, label: "Voltage", value: fmt1(schedule.weldVoltage), unit: "V")
                        fieldRow(index: 3, label: "Travel Spd", value: fmt0(schedule.travelSpeed), unit: "cm/min")

                        sectionHeader("ARC START")
                        fieldRow(index: 4, label: "Start WFS", value: fmt0(schedule.startWireFeedSpeed), unit: "in/min")
                        fieldRow(index: 5, label: "Start V", value: fmt1(schedule.startVoltage), unit: "V")
                        fieldRow(index: 6, label: "Start Time", value: fmt2(schedule.startTime), unit: "sec")
                        fieldRow(index: 7, label: "Pre-Flow", value: fmt2(schedule.gasPreFlowTime), unit: "sec")

                        sectionHeader("ARC END")
                        fieldRow(index: 8, label: "Crater WFS", value: fmt0(schedule.craterFillWFS), unit: "in/min")
                        fieldRow(index: 9, label: "Crater V", value: fmt1(schedule.craterFillVoltage), unit: "V")
                        fieldRow(index: 10, label: "Crater Time", value: fmt2(schedule.craterFillTime), unit: "sec")
                        fieldRow(index: 11, label: "Burnback", value: fmt2(schedule.burnbackTime), unit: "sec")
                        fieldRow(index: 12, label: "Post-Flow", value: fmt2(schedule.gasPostFlowTime), unit: "sec")

                        sectionHeader("GAS")
                        fieldRow(index: 13, label: "Flow Rate", value: fmt0(schedule.gasFlowRate), unit: "CFH")
                    }
                }
                .onChange(of: viewModel.weldScheduleFieldIndex) { _, newValue in
                    withAnimation {
                        proxy.scrollTo(newValue, anchor: .center)
                    }
                }
            }

            // Input bar at bottom
            Divider()
                .background(Color.lcdGreen.opacity(0.3))

            HStack(spacing: 4) {
                Text("INPUT:")
                    .font(.system(size: 8, design: .monospaced))
                    .foregroundStyle(.fanucYellow.opacity(0.7))

                if viewModel.inputBuffer.isEmpty {
                    Text("Type value + ENTER")
                        .font(.system(size: 8, design: .monospaced))
                        .foregroundStyle(.lcdGreen.opacity(0.3))
                } else {
                    Text(viewModel.inputBuffer)
                        .font(.system(size: 10, design: .monospaced).bold())
                        .foregroundStyle(.fanucYellow)
                    Rectangle()
                        .fill(.fanucYellow)
                        .frame(width: 5, height: 10)
                        .opacity(0.7)
                }

                Spacer()

                Text("\u{2191}\u{2193} navigate")
                    .font(.system(size: 7, design: .monospaced))
                    .foregroundStyle(.lcdGreen.opacity(0.35))
            }
        }
    }

    // MARK: - Field Row

    private func fieldRow(index: Int, label: String, value: String, unit: String) -> some View {
        let isSelected = viewModel.weldScheduleFieldIndex == index
        let isEditing = isSelected && !viewModel.inputBuffer.isEmpty

        return HStack(spacing: 0) {
            Text(isSelected ? "\u{25B6}" : " ")
                .font(.system(size: 8, design: .monospaced))
                .foregroundStyle(.fanucYellow)
                .frame(width: 10)

            Text(label)
                .font(.system(size: 9, design: .monospaced))
                .foregroundStyle(isSelected ? .lcdGreen : .lcdGreen.opacity(0.7))

            Spacer()

            if isEditing {
                Text(viewModel.inputBuffer + "_")
                    .font(.system(size: 9, design: .monospaced).bold())
                    .foregroundStyle(.fanucYellow)
            } else {
                Text(value)
                    .font(.system(size: 9, design: .monospaced))
                    .foregroundStyle(isSelected ? .lcdGreen : .lcdGreen.opacity(0.85))
            }

            if !unit.isEmpty {
                Text(" " + unit)
                    .font(.system(size: 7, design: .monospaced))
                    .foregroundStyle(.lcdGreen.opacity(0.4))
            }
        }
        .padding(.vertical, 1)
        .padding(.horizontal, 2)
        .background(isSelected ? Color.lcdGreen.opacity(0.08) : .clear)
        .id(index)
    }

    // MARK: - Helpers

    private func sectionHeader(_ title: String) -> some View {
        Text(title)
            .font(.system(.caption2, design: .monospaced).bold())
            .foregroundStyle(.fanucYellow.opacity(0.7))
            .padding(.top, 3)
    }

    private func fmt0(_ v: Double) -> String { String(format: "%.0f", v) }
    private func fmt1(_ v: Double) -> String { String(format: "%.1f", v) }
    private func fmt2(_ v: Double) -> String { String(format: "%.2f", v) }
}

#Preview {
    LCDWeldScheduleScreen(viewModel: SimulatorViewModel())
        .padding()
        .background(.black)
}
