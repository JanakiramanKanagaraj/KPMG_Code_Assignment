import SwiftUI

struct ProfileView: View {
    let model: HomeViewModel
    let onLogout: () -> Void

    var body: some View {
        NavigationStack {
            List {
                Section("Customer") {
                    switch model.state {
                    case .loaded(let customer):
                        ProfileRow(label: "Name", value: customer.name, symbolName: "person.fill")
                        ProfileRow(label: "Username", value: customer.username, symbolName: "at")
                        ProfileRow(label: "Email", value: customer.email, symbolName: "envelope.fill")
                    case .failed:
                        Text("Customer information is unavailable.")
                            .foregroundStyle(.secondary)
                    case .idle, .loading:
                        ProgressView("Loading profile…")
                    }
                }

                Section {
                    Button("Log Out", role: .destructive, action: onLogout)
                        .accessibilityIdentifier("logoutButton")
                }
            }
            .navigationTitle("Profile")
            .task { await model.loadIfNeeded() }
        }
    }
}

private struct ProfileRow: View {
    let label: String
    let value: String
    let symbolName: String

    var body: some View {
        LabeledContent {
            Text(value)
                .foregroundStyle(.secondary)
        } label: {
            Label(label, systemImage: symbolName)
        }
    }
}
