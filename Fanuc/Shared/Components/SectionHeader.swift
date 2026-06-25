import SwiftUI

struct SectionHeader: View {
    let title: String
    let systemImage: String?

    init(_ title: String, systemImage: String? = nil) {
        self.title = title
        self.systemImage = systemImage
    }

    var body: some View {
        HStack(spacing: 6) {
            if let systemImage {
                Image(systemName: systemImage)
                    .foregroundStyle(.fanucYellow)
            }
            Text(title)
        }
        .font(.title3.bold())
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 16) {
        SectionHeader("Beginner", systemImage: "1.circle.fill")
        SectionHeader("No Icon")
    }
    .padding()
}
