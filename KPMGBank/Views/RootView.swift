import SwiftUI

struct RootView: View {
    let session: AppSession

    var body: some View {
        Group {
            switch session.phase {
            case .launching:
                SplashView()
            case .loggedOut:
                LoginView(session: session)
            case .loggedIn:
                AuthenticatedTabView(session: session)
            }
        }
        .animation(.easeInOut(duration: 0.25), value: session.phase)
        .task {
            await Task.yield()
            session.appDidBecomeReady()
        }
    }
}

struct SplashView: View {
    var body: some View {
        ZStack {
            Color.white
                .ignoresSafeArea()

            VStack(spacing: 16) {
                Image(systemName: "building.columns.fill")
                    .font(.system(size: 64))
                    .accessibilityHidden(true)
                Text("Horizon Bank")
                    .font(.largeTitle.bold())
                Text("Banking made simple")
                    .font(.headline)
                    .opacity(0.85)
            }
            .foregroundStyle(.indigo)
            .accessibilityElement(children: .combine)
        }
        .preferredColorScheme(.light)
    }
}
