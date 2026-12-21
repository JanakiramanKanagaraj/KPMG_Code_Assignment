import Foundation

struct Customer: Codable, Equatable, Identifiable, Sendable {
    let id: Int
    let name: String
    let username: String
    let email: String
}
