import Foundation
import Observation

@MainActor
@Observable
final class AppSession {
    enum Phase {
        case launching
        case loggedOut
        case loggedIn
    }

    private(set) var phase: Phase = .launching
    let homeModel: HomeViewModel

    init(homeModel: HomeViewModel = HomeViewModel()) {
        self.homeModel = homeModel
    }

    func appDidBecomeReady() {
        guard phase == .launching else { return }
        phase = .loggedOut
    }

    func logIn() {
        phase = .loggedIn
    }

    func logOut() {
        phase = .loggedOut
    }
}
