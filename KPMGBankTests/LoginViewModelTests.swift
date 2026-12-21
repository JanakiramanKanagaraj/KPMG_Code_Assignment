import Foundation
import Testing
@testable import KPMGBank

@MainActor
struct LoginViewModelTests {
    @Test("Launch completes on the login screen for a signed-out user")
    func launchNavigatesToLogin() {
        let session = AppSession(userDefaults: makeUserDefaults())

        #expect(session.phase == .launching)

        session.appDidBecomeReady()

        #expect(session.phase == .loggedOut)
    }

    @Test("Launch restores the authenticated screen for a signed-in user")
    func launchRestoresAuthenticatedSession() {
        let defaults = makeUserDefaults()
        defaults.set(true, forKey: "isLoggedIn")
        let session = AppSession(userDefaults: defaults)

        #expect(session.phase == .launching)

        session.appDidBecomeReady()

        #expect(session.phase == .loggedIn)
    }

    @Test("Entered valid login credentials succeed")
    func enteredValidCredentialsSucceed() {
        let model = LoginViewModel()

        model.username = "testuser"
        model.password = "Password123"

        #expect(model.username == "testuser")
        #expect(model.password == "Password123")
        #expect(model.login())
        #expect(model.errorMessage == nil)
    }

    @Test("Invalid credentials show a clear error")
    func invalidCredentialsFail() {
        let model = LoginViewModel()
        model.username = "wrong"
        model.password = "credentials"

        #expect(!model.login())
        #expect(model.errorMessage == LoginValidationError.invalidCredentials.localizedDescription)
    }

    @Test("Wrong password keeps the user on the login screen")
    func wrongPasswordDoesNotNavigate() {
        let session = AppSession(userDefaults: makeUserDefaults())
        session.appDidBecomeReady()
        let model = LoginViewModel()
        model.username = "testuser"
        model.password = "WrongPassword"

        if model.login() {
            session.logIn()
        }

        #expect(session.phase == .loggedOut)
        #expect(model.errorMessage == LoginValidationError.invalidCredentials.localizedDescription)
    }

    @Test("Correct password navigates to the authenticated app")
    func correctPasswordNavigates() {
        let defaults = makeUserDefaults()
        let session = AppSession(userDefaults: defaults)
        session.appDidBecomeReady()
        let model = LoginViewModel()
        model.username = "testuser"
        model.password = "Password123"

        if model.login() {
            session.logIn()
        }

        #expect(session.phase == .loggedIn)
        #expect(defaults.bool(forKey: "isLoggedIn"))
    }

    private func makeUserDefaults() -> UserDefaults {
        let suiteName = "LoginViewModelTests.\(UUID().uuidString)"
        guard let defaults = UserDefaults(suiteName: suiteName) else {
            preconditionFailure("Unable to create isolated user defaults")
        }
        defaults.removePersistentDomain(forName: suiteName)
        return defaults
    }
}
