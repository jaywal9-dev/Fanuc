
import SwiftUI

struct WeldScheduleEditorView: View {
    var viewModel: SimulatorViewModel
    @Environment(\.dismiss) private var dismiss

    private var scheduleIndex: Int {
        viewModel.selectedWeldScheduleIndex
    }

    var body: some View {
        NavigationStack {
            Form {
                if scheduleIndex < viewModel.weldSchedules.count {
                    Section("Schedule \(viewModel.weldSchedules[scheduleIndex].scheduleNumber)") {
                        TextField("Name", text: binding(\.name))
                    }

                    Section("Weld Parameters") {
                        parameterRow("Wire Feed Speed", value: binding(\.weldWireFeedSpeed), unit: "in/min", range: 50...800)
                        parameterRow("Voltage", value: binding(\.weldVoltage), unit: "V", range: 14...40)
                        parameterRow("Travel Speed", value: binding(\.travelSpeed), unit: "cm/min", range: 5...200)
                    }

                    Section("Arc Start") {
                        parameterRow("Start WFS", value: binding(\.startWireFeedSpeed), unit: "in/min", range: 50...600)
                        parameterRow("Start Voltage", value: binding(\.startVoltage), unit: "V", range: 14...35)
                        parameterRow("Start Time", value: binding(\.startTime), unit: "sec", range: 0.1...3.0)
                        parameterRow("Gas Pre-Flow", value: binding(\.gasPreFlowTime), unit: "sec", range: 0.1...2.0)
                    }

                    Section("Arc End / Crater Fill") {
                        parameterRow("Crater Fill WFS", value: binding(\.craterFillWFS), unit: "in/min", range: 50...500)
                        parameterRow("Crater Fill Voltage", value: binding(\.craterFillVoltage), unit: "V", range: 14...35)
                        parameterRow("Crater Fill Time", value: binding(\.craterFillTime), unit: "sec", range: 0.1...3.0)
                        parameterRow("Burnback Time", value: binding(\.burnbackTime), unit: "sec", range: 0.01...0.5)
                        parameterRow("Gas Post-Flow", value: binding(\.gasPostFlowTime), unit: "sec", range: 0.1...3.0)
                    }

                    Section("Gas") {
                        Picker("Gas Type", selection: binding(\.gasType)) {
                            ForEach(GasType.allCases, id: \.self) { gas in
                                Text(gas.rawValue).tag(gas)
                            }
                        }
                        parameterRow("Flow Rate", value: binding(\.gasFlowRate), unit: "CFH", range: 15...60)
                    }
                }
            }
            .navigationTitle("Weld Schedule")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        WeldSchedule.save(viewModel.weldSchedules)
                        dismiss()
                    }
                }
                ToolbarItem(placement: .bottomBar) {
                    HStack {
                        Button("Previous") {
                            if viewModel.selectedWeldScheduleIndex > 0 {
                                viewModel.selectedWeldScheduleIndex -= 1
                            }
                        }
                        .disabled(viewModel.selectedWeldScheduleIndex == 0)

                        Spacer()

                        Text("Schedule \(scheduleIndex + 1) of \(viewModel.weldSchedules.count)")
                            .font(.caption)

                        Spacer()

                        Button("Next / Add") {
                            if viewModel.selectedWeldScheduleIndex < viewModel.weldSchedules.count - 1 {
                                viewModel.selectedWeldScheduleIndex += 1
                            } else {
                                viewModel.weldSchedules.append(
                                    WeldSchedule(scheduleNumber: viewModel.weldSchedules.count + 1)
                                )
                                viewModel.selectedWeldScheduleIndex = viewModel.weldSchedules.count - 1
                                WeldSchedule.save(viewModel.weldSchedules)
                            }
                        }
                    }
                }
            }
        }
    }

    private func binding<T>(_ keyPath: WritableKeyPath<WeldSchedule, T>) -> Binding<T> {
        Binding(
            get: {
                guard scheduleIndex < viewModel.weldSchedules.count else {
                    return WeldSchedule.defaultSchedule[keyPath: keyPath]
                }
                return viewModel.weldSchedules[scheduleIndex][keyPath: keyPath]
            },
            set: { newValue in
                guard scheduleIndex < viewModel.weldSchedules.count else { return }
                viewModel.weldSchedules[scheduleIndex][keyPath: keyPath] = newValue
            }
        )
    }

    @ViewBuilder
    private func parameterRow(_ label: String, value: Binding<Double>, unit: String, range: ClosedRange<Double>) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(label)
                Spacer()
                Text(String(format: unit == "sec" ? "%.2f" : "%.1f", value.wrappedValue))
                    .font(.system(.body, design: .monospaced))
                    .foregroundStyle(.fanucYellow)
                Text(unit)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Slider(value: value, in: range)
                .tint(.fanucYellow)
        }
    }
}

#Preview {
    WeldScheduleEditorView(viewModel: SimulatorViewModel())
}
