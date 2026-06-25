import SwiftUI
import SwiftData

@main
struct FanucApp: App {
    @AppStorage("appearanceMode") private var appearanceMode: String = AppearanceMode.system.rawValue
    @AppStorage("hasAcceptedDisclaimer") private var hasAcceptedDisclaimer = false

    private var colorScheme: ColorScheme? {
        AppearanceMode(rawValue: appearanceMode)?.colorScheme
    }

    var body: some Scene {
        WindowGroup {
            if hasAcceptedDisclaimer {
                AppTabView()
                    .preferredColorScheme(colorScheme)
            } else {
                DisclaimerAcceptanceView()
                    .preferredColorScheme(colorScheme)
            }
        }
        .modelContainer(for: [UserProgress.self, QuizResult.self, SavedProgram.self])
    }
}
