import SwiftUI

struct ProgramNameInputView: View {
    var viewModel: SimulatorViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var programName: String = ""
    @FocusState private var isNameFocused: Bool

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                VStack(spacing: 8) {
                    Text("NEW PROGRAM")
                        .font(.system(.headline, design: .monospaced))
                        .foregroundStyle(.fanucYellow)

                    Text("Enter a name for your TP program (max 8 characters)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }

                TextField("PROGRAM", text: $programName)
                    .textInputAutocapitalization(.characters)
                    .font(.system(.title2, design: .monospaced).bold())
                    .multilineTextAlignment(.center)
                    .padding()
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    .focused($isNameFocused)
                    .onChange(of: programName) { _, newValue in
                        let filtered = String(newValue
                            .uppercased()
                            .filter { $0.isLetter || $0.isNumber || $0 == "_" }
                            .prefix(8))
                        if filtered != newValue {
                            programName = filtered
                        }
                    }

                Spacer()
            }
            .padding()
            .navigationTitle("Create Program")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Create") {
                        viewModel.createProgram(name: programName)
                        dismiss()
                    }
                    .bold()
                    .disabled(programName.isEmpty)
                }
            }
            .onAppear {
                isNameFocused = true
            }
        }
    }
}

#Preview {
    ProgramNameInputView(viewModel: SimulatorViewModel())
}
