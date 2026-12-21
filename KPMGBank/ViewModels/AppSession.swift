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

    private enum StorageKey {
        static let isLoggedIn = "isLoggedIn"
    }

    private(set) var phase: Phase = .launching
    let homeModel: HomeViewModel
    private let userDefaults: UserDefaults

    init(
        homeModel: HomeViewModel? = nil,
        userDefaults: UserDefaults = .standard
    ) {
        self.homeModel = homeModel ?? HomeViewModel()
        self.userDefaults = userDefaults
    }

    func appDidBecomeReady() {
        guard phase == .launching else { return }
        phase = userDefaults.bool(forKey: StorageKey.isLoggedIn) ? .loggedIn : .loggedOut
    }

    func logIn() {
        userDefaults.set(true, forKey: StorageKey.isLoggedIn)
        phase = .loggedIn
    }

    func logOut() {
        userDefaults.removeObject(forKey: StorageKey.isLoggedIn)
        phase = .loggedOut
    }
}
