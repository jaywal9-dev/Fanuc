import SwiftUI
import MessageUI

struct AboutView: View {
    @State private var showingContactForm = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // App info header
                VStack(spacing: 12) {
                    Image(systemName: "wrench.and.screwdriver")
                        .font(.system(size: 50))
                        .foregroundStyle(.fanucYellow)
                    Text("FANUC Robot Training")
                        .font(.title.bold())
                    Text("Version \(appVersion)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical)

                // Disclaimer section
                SectionHeader("Disclaimer", systemImage: "exclamationmark.triangle.fill")

                VStack(alignment: .leading, spacing: 12) {
                    DisclaimerItem(
                        title: "Independent Application — Not Affiliated with FANUC",
                        text: "This application was designed and created by an independent owner-operator. It is not affiliated with, endorsed by, sponsored by, or associated with FANUC Corporation or any of its subsidiaries, partners, or authorized training providers. All FANUC-related terminology is used solely for educational reference."
                    )

                    DisclaimerItem(
                        title: "For Training & Educational Purposes Only",
                        text: "This application is designed strictly for educational and training reference purposes. It is not intended to replace official FANUC training programs, certifications, or manufacturer documentation. It should not be used as a sole source of instruction for operating real robotic equipment."
                    )

                    DisclaimerItem(
                        title: "No Liability — Use at Your Own Risk",
                        text: "By using this application, you acknowledge and agree that the developer assumes no liability whatsoever for any damages, injuries, losses, or consequences — direct or indirect — that may arise from the use or misuse of the information, training content, or simulator provided in this app. You use this application entirely at your own risk."
                    )

                    DisclaimerItem(
                        title: "Machine Variations",
                        text: "The information, procedures, and simulator behavior in this app may not be identical to your specific FANUC robot model, software version, or facility configuration. Robot parameters, menu options, and operational procedures can vary significantly between models, software versions, and custom installations."
                    )

                    DisclaimerItem(
                        title: "Always Consult Official Sources",
                        text: "Before operating any FANUC robotic equipment, always refer to the official FANUC operator and maintenance manuals for your specific robot model, follow your facility's standard operating procedures, and complete all required manufacturer-approved training."
                    )
                }
                .padding()
                .background(.orange.opacity(0.08), in: RoundedRectangle(cornerRadius: 12))

                // Contact section
                SectionHeader("Contact & Feedback", systemImage: "envelope.fill")

                VStack(alignment: .leading, spacing: 12) {
                    Text("We want to hear from you! Help us improve this app by sharing your feedback.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Button {
                        showingContactForm = true
                    } label: {
                        HStack {
                            Image(systemName: "paperplane.fill")
                            Text("Submit Feedback")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.fanucYellow, in: RoundedRectangle(cornerRadius: 12))
                        .foregroundStyle(.black)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        ContactReasonRow(icon: "questionmark.circle", text: "Ask a question about the app")
                        ContactReasonRow(icon: "lightbulb", text: "Suggest a new feature or improvement")
                        ContactReasonRow(icon: "ant", text: "Report a bug or incorrect information")
                        ContactReasonRow(icon: "book.closed", text: "Request additional training content")
                    }
                    .padding(.top, 4)
                }
                .padding()
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
            }
            .padding()
        }
        .navigationTitle("About")
        .sheet(isPresented: $showingContactForm) {
            ContactFormView()
        }
    }

    private var appVersion: String {
        let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
        return "\(version) (\(build))"
    }
}

// MARK: - Supporting Views

struct DisclaimerItem: View {
    let title: String
    let text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.subheadline.bold())
                .foregroundStyle(.orange)
            Text(text)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

struct ContactReasonRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .foregroundStyle(.fanucYellow)
                .frame(width: 20)
            Text(text)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}

// MARK: - Contact Form

struct ContactFormView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var email = ""
    @State private var category: FeedbackCategory = .suggestion
    @State private var message = ""
    @State private var showingConfirmation = false

    enum FeedbackCategory: String, CaseIterable, Identifiable {
        case question = "Question"
        case suggestion = "Suggestion"
        case bugReport = "Bug Report"
        case contentRequest = "Content Request"

        var id: String { rawValue }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Your Info") {
                    TextField("Name", text: $name)
                        .textContentType(.name)
                    TextField("Email", text: $email)
                        .textContentType(.emailAddress)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                }

                Section("Feedback") {
                    Picker("Category", selection: $category) {
                        ForEach(FeedbackCategory.allCases) { cat in
                            Text(cat.rawValue).tag(cat)
                        }
                    }

                    ZStack(alignment: .topLeading) {
                        if message.isEmpty {
                            Text("Describe your question, suggestion, or issue...")
                                .foregroundStyle(.tertiary)
                                .padding(.top, 8)
                                .padding(.leading, 4)
                        }
                        TextEditor(text: $message)
                            .frame(minHeight: 150)
                    }
                }

                Section {
                    Button {
                        sendFeedback()
                    } label: {
                        HStack {
                            Spacer()
                            Text("Submit")
                                .fontWeight(.semibold)
                            Spacer()
                        }
                    }
                    .disabled(message.isEmpty || email.isEmpty)
                }
            }
            .navigationTitle("Send Feedback")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
            .alert("Feedback Submitted", isPresented: $showingConfirmation) {
                Button("OK") { dismiss() }
            } message: {
                Text("Thank you for your feedback! We'll review your submission and get back to you if needed.")
            }
        }
    }

    private static let feedbackRecipient: String = {
        let parts: [UInt8] = [74, 97, 115, 111, 110, 119, 97, 108, 64, 109, 101, 46, 99, 111, 109]
        return String(parts.map { Character(UnicodeScalar($0)) })
    }()

    private func sendFeedback() {
        let subject = "[\(category.rawValue)] Fanuc Training App Feedback"
        let body = "Name: \(name)\nEmail: \(email)\nCategory: \(category.rawValue)\n\n\(message)"
        let recipient = Self.feedbackRecipient

        if let encodedSubject = subject.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
           let encodedBody = body.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
           let url = URL(string: "mailto:\(recipient)?subject=\(encodedSubject)&body=\(encodedBody)") {
            UIApplication.shared.open(url)
        }

        showingConfirmation = true
    }
}

#Preview {
    NavigationStack {
        AboutView()
    }
}
