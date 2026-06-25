import SwiftUI
import SwiftData

struct ContentView: View {
    var body: some View {
        AppTabView()
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [UserProgress.self, QuizResult.self], inMemory: true)
}
