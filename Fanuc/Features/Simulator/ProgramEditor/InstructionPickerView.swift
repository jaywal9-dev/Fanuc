import SwiftUI

struct InstructionPickerView: View {
    var viewModel: SimulatorViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var selectedCategory = InstructionCategory.motion
    @State private var motionType = MotionTypeOption.joint
    @State private var speedValue: String = "50"
    @State private var termination: Termination = .fine
    @State private var scheduleNumber: Int = 1
    @State private var labelNumber: Int = 1
    @State private var waitSeconds: String = "1.0"
    @State private var callProgramName: String = ""

    enum InstructionCategory: String, CaseIterable {
        case motion = "Motion"
        case weld = "Weld"
        case logic = "Logic"
    }

    enum MotionTypeOption: String, CaseIterable {
        case joint = "J (Joint)"
        case linear = "L (Linear)"
        case circular = "C (Circular)"
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Instruction Type") {
                    Picker("Category", selection: $selectedCategory) {
                        ForEach(InstructionCategory.allCases, id: \.self) { cat in
                            Text(cat.rawValue).tag(cat)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                switch selectedCategory {
                case .motion:
                    motionSection
                case .weld:
                    weldSection
                case .logic:
                    logicSection
                }
            }
            .navigationTitle("Add Instruction")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        addInstruction()
                        dismiss()
                    }
                    .bold()
                }
            }
        }
    }

    // MARK: - Motion Section

    @ViewBuilder
    private var motionSection: some View {
        Section("Motion Type") {
            Picker("Type", selection: $motionType) {
                ForEach(MotionTypeOption.allCases, id: \.self) { type in
                    Text(type.rawValue).tag(type)
                }
            }
        }

        Section("Parameters") {
            HStack {
                Text("Speed")
                Spacer()
                TextField("Speed", text: $speedValue)
                    .keyboardType(.numberPad)
                    .frame(width: 60)
                    .multilineTextAlignment(.trailing)
                Text(motionType == .joint ? "%" : "mm/sec")
                    .foregroundStyle(.secondary)
            }

            Picker("Termination", selection: $termination) {
                ForEach(Termination.allCases, id: \.self) { term in
                    Text(term.rawValue).tag(term)
                }
            }
        }

        Section {
            Text("Position will be taught from current robot location")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }

    // MARK: - Weld Section

    @ViewBuilder
    private var weldSection: some View {
        Section("Weld Command") {
            Stepper("Schedule: \(scheduleNumber)", value: $scheduleNumber, in: 1...10)
        }

        Section {
            Text("Arc Start begins the welding sequence using the selected schedule. Arc End performs crater fill and stops the arc.")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }

    // MARK: - Logic Section

    @ViewBuilder
    private var logicSection: some View {
        Section("Logic Command") {
            Stepper("Label Number: \(labelNumber)", value: $labelNumber, in: 1...99)

            TextField("Program Name (for CALL)", text: $callProgramName)
                .textInputAutocapitalization(.characters)

            HStack {
                Text("Wait Time")
                Spacer()
                TextField("Seconds", text: $waitSeconds)
                    .keyboardType(.decimalPad)
                    .frame(width: 60)
                    .multilineTextAlignment(.trailing)
                Text("sec")
                    .foregroundStyle(.secondary)
            }
        }
    }

    // MARK: - Add Instruction

    private func addInstruction() {
        let speed = Int(speedValue) ?? 50
        let type: InstructionType

        switch selectedCategory {
        case .motion:
            if let position = viewModel.teachPosition() {
                switch motionType {
                case .joint:
                    type = .jointMove(positionIndex: position.index, speedPercent: speed, termination: termination)
                case .linear:
                    type = .linearMove(positionIndex: position.index, speedMmSec: speed, termination: termination)
                case .circular:
                    type = .circularMove(viaPositionIndex: position.index, endPositionIndex: position.index, speedMmSec: speed, termination: termination)
                }
            } else {
                return
            }
            viewModel.addInstruction(type)
            return

        case .weld:
            viewModel.addInstruction(.arcStart(scheduleIndex: scheduleNumber))
            viewModel.addInstruction(.arcEnd(scheduleIndex: scheduleNumber))
            return

        case .logic:
            if !callProgramName.isEmpty {
                type = .callProgram(programName: callProgramName.uppercased())
            } else if let seconds = Double(waitSeconds), seconds > 0 {
                type = .waitTime(seconds: seconds)
            } else {
                type = .label(index: labelNumber)
            }
        }

        viewModel.addInstruction(type)
    }
}

#Preview {
    InstructionPickerView(viewModel: SimulatorViewModel())
}
