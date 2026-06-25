import SwiftUI

struct InfoCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    InfoCard {
        VStack(alignment: .leading, spacing: 8) {
            Text("Robot Safety")
                .font(.headline)
            Text("Learn the fundamentals of safe robot operation.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
    .padding()
}
