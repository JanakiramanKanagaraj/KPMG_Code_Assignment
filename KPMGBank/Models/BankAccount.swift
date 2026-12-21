import Foundation

struct BankAccount: Identifiable, Equatable, Sendable {
    let id: String
    let type: String
    let maskedNumber: String
    let balance: Decimal
    let symbolName: String

    static let samples: [BankAccount] = [
        BankAccount(id: "current", type: "Current Account", maskedNumber: "•••• 1234", balance: 5_250, symbolName: "building.columns.fill"),
        BankAccount(id: "savings", type: "Savings Account", maskedNumber: "•••• 5678", balance: 12_750, symbolName: "banknote.fill"),
        BankAccount(id: "credit", type: "Credit Card", maskedNumber: "•••• 9012", balance: 1_200, symbolName: "creditcard.fill")
    ]
}
