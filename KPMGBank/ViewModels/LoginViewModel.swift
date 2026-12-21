import Foundation
import Observation

enum LoginValidationError: LocalizedError, Equatable {
    case missingUsername
    case missingPassword
    case invalidCredentials

    var errorDescription: String? {
        switch self {
        case .missingUsername:
            "Enter your username."
        case .missingPassword:
            "Enter your password."
        case .invalidCredentials:
            "The username or password is incorrect."
        }
    }
}

@MainActor
@Observable
final class LoginViewModel {
    var username = ""
    var password = ""
    private(set) var errorMessage: String?

    func login() -> Bool {
        do {
            try validate(username: username, password: password)
            errorMessage = nil
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }

    func validate(username: String, password: String) throws {
        guard !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw LoginValidationError.missingUsername
        }
        guard !password.isEmpty else {
            throw LoginValidationError.missingPassword
        }
        guard username == "testuser", password == "Password123" else {
            throw LoginValidationError.invalidCredentials
        }
    }
}
