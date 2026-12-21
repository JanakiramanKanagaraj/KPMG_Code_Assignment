import Foundation
import Observation

@MainActor
@Observable
final class HomeViewModel {
    enum State: Equatable {
        case idle
        case loading
        case loaded(Customer)
        case failed(String)
    }

    private(set) var state: State = .idle
    let accounts = BankAccount.samples
    private let service: any CustomerService

    init(service: any CustomerService = APIClient()) {
        self.service = service
    }

    func loadIfNeeded() async {
        guard state == .idle else { return }
        await load()
    }

    func load() async {
        state = .loading
        do {
            state = .loaded(try await service.fetchCustomer())
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
