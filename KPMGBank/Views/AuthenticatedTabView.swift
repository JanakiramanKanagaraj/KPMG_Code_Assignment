import SwiftUI

struct AuthenticatedTabView: View {
    let session: AppSession

    var body: some View {
        TabView {
            Tab("Home", systemImage: "house.fill") {
                HomeView(model: session.homeModel)
            }

            Tab("Payments", systemImage: "arrow.left.arrow.right") {
                PlaceholderView(
                    title: "Payments",
                    message: "Move money and manage payees here.",
                    symbolName: "sterlingsign.arrow.trianglehead.counterclockwise.rotate.90"
                )
            }

            Tab("Cards", systemImage: "creditcard.fill") {
                PlaceholderView(
                    title: "Cards",
                    message: "Your card controls will appear here.",
                    symbolName: "creditcard.and.123"
                )
            }

            Tab("Profile", systemImage: "person.crop.circle.fill") {
                ProfileView(model: session.homeModel, onLogout: session.logOut)
            }
        }
        .tint(.indigo)
    }
}

private struct PlaceholderView: View {
    let title: String
    let message: String
    let symbolName: String

    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                title,
                systemImage: symbolName,
                description: Text(message)
            )
            .navigationTitle(title)
        }
    }
}
