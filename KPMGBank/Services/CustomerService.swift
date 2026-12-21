import Foundation

protocol CustomerService: Sendable {
    func fetchCustomer() async throws -> Customer
}

enum CustomerServiceError: LocalizedError, Equatable {
    case invalidResponse
    case noCustomers

    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            "We couldn't load your details. Please try again."
        case .noCustomers:
            "No customer details are currently available."
        }
    }
}

struct APIClient: CustomerService {
    private let session: URLSession
    private let endpoint = URL(string: "https://jsonplaceholder.typicode.com/users")!

    init(session: URLSession = .shared) {
        self.session = session
    }

    func fetchCustomer() async throws -> Customer {
        let (data, response) = try await session.data(from: endpoint)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw CustomerServiceError.invalidResponse
        }

        let customers = try JSONDecoder().decode([Customer].self, from: data)
        guard let customer = customers.first else {
            throw CustomerServiceError.noCustomers
        }
        return customer
    }
}
