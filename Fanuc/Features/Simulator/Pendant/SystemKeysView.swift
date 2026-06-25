import SwiftUI

/// Single row of system keys matching real Fanuc iPendant:
/// SHIFT | MENU | SELECT | EDIT | DATA | FCTN | SHIFT
struct SystemKeysView: View {
    var viewModel: SimulatorViewModel

    private let kh: CGFloat = 26
    private let sp: CGFloat = 3

    var body: some View {
        HStack(spacing: sp) {
            sysKey("SHIFT", id: .shift, isActive: viewModel.isShiftActive) { viewModel.toggleShift() }
            sysKey("MENU", id: .menu) { viewModel.showMenu() }
            sysKey("SELECT", id: .select) { viewModel.showSelect() }
            sysKey("EDIT", id: .edit) { viewModel.showProgramEditor() }
            sysKey("DATA", id: .data) { viewModel.showDataTypeSelect() }
            sysKey("FCTN", id: .fctn) { viewModel.showFctnMenu() }
            sysKey("SHIFT", id: .shift, isActive: viewModel.isShiftActive) { viewModel.toggleShift() }
        }
    }

    private func sysKey(_ label: String, id: PendantButtonID, isActive: Bool = false, action: @escaping () -> Void) -> some View {
        PendantKey(label, color: .pendantBlue, fontSize: 8, height: kh, isActive: isActive) {
            if viewModel.isTrainingMode {
                viewModel.showButtonInfo(id)
            } else {
                action()
            }
        }
    }
}

#Preview {
    SystemKeysView(viewModel: SimulatorViewModel())
        .padding()
        .background(Color.pendantBody)
}
