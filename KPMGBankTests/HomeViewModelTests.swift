import Foundation
import Testing
@testable import KPMGBank

private struct StubCustomerService: CustomerService {
    enum Outcome: Sendable {
        case success(Customer)
        case failure
    }

    let outcome: Outcome

    func fetchCustomer() async throws -> Customer {
        switch outcome {
        case .success(let customer):
            customer
        case .failure:
            throw CustomerServiceError.invalidResponse
        }
    }
}

@MainActor
struct HomeViewModelTests {
    @Test("Successful retrieval exposes the customer")
    func successfulRetrieval() async {
        let customer = Customer(
            id: 1,
            name: "Jane Customer",
            username: "jane",
            email: "jane@example.com"
        )
        let model = HomeViewModel(
            service: StubCustomerService(outcome: .success(customer))
        )

        await model.load()

        #expect(model.state == .loaded(customer))
        #expect(model.accounts.count == 3)
    }

    @Test("A service failure exposes a recoverable error state")
    func failedRetrieval() async {
        let model = HomeViewModel(
            service: StubCustomerService(outcome: .failure)
        )

        await model.load()

        #expect(
            model.state == .failed(
                CustomerServiceError.invalidResponse.localizedDescription
            )
        )
    }
}
