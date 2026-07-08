import SwiftUI

struct LevelBadge: View {
    let level: TrainingLevel

    var body: some View {
        Label(level.displayName, systemImage: level.systemImage)
            .font(.caption.bold())
            .foregroundStyle(.white)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(level.color, in: Capsule())
            .accessibilityLabel("\(level.displayName) level")
    }
}

#Preview {
    VStack(spacing: 12) {
        LevelBadge(level: .beginner)
        LevelBadge(level: .intermediate)
        LevelBadge(level: .advanced)
    }
}
