import SwiftUI

struct DisclaimerAcceptanceView: View {
    @AppStorage("hasAcceptedDisclaimer") private var hasAcceptedDisclaimer = false
    @State private var scrolledToBottom = false

    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 8) {
                Image(systemName: "exclamationmark.triangle.fill")
                    .font(.system(size: 44))
                    .foregroundStyle(.orange)
                Text("Disclaimer & Terms of Use")
                    .font(.title2.bold())
                Text("Please read carefully before continuing")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(.top, 32)
            .padding(.bottom, 16)

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    DisclaimerSection(
                        title: "Independent Application",
                        text: "This application was designed and created by an independent owner-operator. It is not affiliated with, endorsed by, sponsored by, or associated with FANUC Corporation or any of its subsidiaries, partners, or authorized training providers. All FANUC-related terminology is used solely for educational reference."
                    )

                    DisclaimerSection(
                        title: "For Training & Educational Purposes Only",
                        text: "This application is designed strictly for educational and training reference purposes. It is not intended to replace official FANUC training programs, certifications, or manufacturer documentation. It should not be used as a sole source of instruction for operating real robotic equipment."
                    )

                    DisclaimerSection(
                        title: "No Liability — Use at Your Own Risk",
                        text: "By using this application, you acknowledge and agree that the developer assumes no liability whatsoever for any damages, injuries, losses, or consequences — direct or indirect — that may arise from the use or misuse of the information, training content, or simulator provided in this app. You use this application entirely at your own risk."
                    )

                    DisclaimerSection(
                        title: "Machine Variations",
                        text: "The information, procedures, and simulator behavior in this app may not be identical to your specific FANUC robot model, software version, or facility configuration. Robot parameters, menu options, and operational procedures can vary significantly between models, software versions, and custom installations."
                    )

                    DisclaimerSection(
                        title: "Always Consult Official Sources",
                        text: "Before operating any FANUC robotic equipment, always refer to the official FANUC operator and maintenance manuals for your specific robot model, follow your facility's standard operating procedures, and complete all required manufacturer-approved training."
                    )

                    Color.clear
                        .frame(height: 1)
                        .onAppear { scrolledToBottom = true }
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 16)
            }

            VStack(spacing: 12) {
                Divider()

                Text("By tapping \"I Agree\" you confirm that you have read, understood, and accept all terms above.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                Button {
                    withAnimation {
                        hasAcceptedDisclaimer = true
                    }
                } label: {
                    Text("I Agree")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.fanucYellow, in: RoundedRectangle(cornerRadius: 14))
                        .foregroundStyle(.black)
                }
                .padding(.horizontal, 24)
                .disabled(!scrolledToBottom)
                .opacity(scrolledToBottom ? 1.0 : 0.4)
            }
            .padding(.bottom, 32)
        }
        .background(Color(.systemBackground))
        .interactiveDismissDisabled()
    }
}

private struct DisclaimerSection: View {
    let title: String
    let text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 8) {
                Circle()
                    .fill(.orange)
                    .frame(width: 8, height: 8)
                Text(title)
                    .font(.subheadline.bold())
            }
            Text(text)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

#Preview {
    DisclaimerAcceptanceView()
}
