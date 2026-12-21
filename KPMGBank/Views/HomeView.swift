import SwiftUI

struct HomeView: View {
    let model: HomeViewModel

    var body: some View {
        NavigationStack {
            Group {
                switch model.state {
                case .idle, .loading:
                    ProgressView("Loading your accounts…")
                case .loaded(let customer):
                    AccountSummary(
                        customerName: customer.name,
                        username: customer.username,
                        email: customer.email,
                        accounts: model.accounts
                    )
                    .refreshable { await model.load() }
                case .failed(let message):
                    ErrorState(message: message) {
                        Task { await model.load() }
                    }
                }
            }
            .navigationTitle("Home")
            .task { await model.loadIfNeeded() }
        }
    }
}

private struct AccountSummary: View {
    let customerName: String
    let username: String
    let email: String
    let accounts: [BankAccount]

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 20) {
                CustomerHeader(name: customerName, username: username, email: email)
                Text("Your accounts")
                    .font(.title2.bold())
                    .accessibilityAddTraits(.isHeader)

                ForEach(accounts) { account in
                    AccountCard(
                        type: account.type,
                        maskedNumber: account.maskedNumber,
                        balance: account.balance,
                        symbolName: account.symbolName
                    )
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
    }
}

private struct CustomerHeader: View {
    let name: String
    let username: String
    let email: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Welcome back")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Text(name)
                .font(.largeTitle.bold())
            Label("@\(username)", systemImage: "person.fill")
            Label(email, systemImage: "envelope.fill")
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}

private struct AccountCard: View {
    let type: String
    let maskedNumber: String
    let balance: Decimal
    let symbolName: String

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: symbolName)
                .font(.title2)
                .foregroundStyle(.indigo)
                .frame(width: 44, height: 44)
                .background(.indigo.opacity(0.12), in: Circle())
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 5) {
                Text(type)
                    .font(.headline)
                Text(maskedNumber)
                    .font(.subheadline.monospaced())
                    .foregroundStyle(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 5) {
                Text("Available")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(balance, format: .currency(code: "GBP"))
                    .font(.headline)
            }
        }
        .padding()
        .background(.background, in: RoundedRectangle(cornerRadius: 18))
        .accessibilityElement(children: .combine)
    }
}

private struct ErrorState: View {
    let message: String
    let retry: () -> Void

    var body: some View {
        ContentUnavailableView {
            Label("Unable to load accounts", systemImage: "wifi.exclamationmark")
        } description: {
            Text(message)
        } actions: {
            Button("Try Again", action: retry)
                .buttonStyle(.borderedProminent)
        }
    }
}
