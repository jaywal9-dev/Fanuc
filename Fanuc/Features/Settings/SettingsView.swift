import SwiftUI

struct SettingsView: View {
    @AppStorage("appearanceMode") private var appearanceMode: String = AppearanceMode.system.rawValue
    @AppStorage("defaultPendantStyle") private var useClassicPendant: Bool = false
    @AppStorage("defaultTrainingMode") private var defaultTrainingMode: Bool = false
    @AppStorage("rememberLastTab") private var rememberLastTab: Bool = true

    private var selectedAppearance: Binding<AppearanceMode> {
        Binding(
            get: { AppearanceMode(rawValue: appearanceMode) ?? .system },
            set: { appearanceMode = $0.rawValue }
        )
    }

    var body: some View {
        Form {
            Section {
                Picker("Appearance", selection: selectedAppearance) {
                    ForEach(AppearanceMode.allCases) { mode in
                        Text(mode.displayName).tag(mode)
                    }
                }
            } header: {
                Text("Appearance")
            } footer: {
                Text("Choose System to follow your device's appearance setting.")
            }

            Section("Simulator Defaults") {
                Toggle("Classic Pendant (R-30iB)", isOn: $useClassicPendant)

                Toggle("Training Mode", isOn: $defaultTrainingMode)
            }

            Section {
                Toggle("Remember Last Tab", isOn: $rememberLastTab)
            } header: {
                Text("Navigation")
            } footer: {
                Text("Reopen the app on the last tab you were using.")
            }

            Section("About") {
                NavigationLink {
                    AboutView()
                } label: {
                    HStack {
                        Text("About & Disclaimer")
                        Spacer()
                        Text(appVersion)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .navigationTitle("Settings")
    }

    private var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
}
