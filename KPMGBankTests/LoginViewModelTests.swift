import Testing
@testable import KPMGBank

@MainActor
struct LoginViewModelTests {
    @Test("Valid demo credentials succeed")
    func validCredentialsSucceed() {
        let model = LoginViewModel()
        model.username = "testuser"
        model.password = "Password123"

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
}
