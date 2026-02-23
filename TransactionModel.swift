import Foundation

typealias TransactionGroup = Dictionary<String, [Transaction]>

struct Transaction: Identifiable, Hashable {
    let id: Int
    var date: Date
    let amount: Double
    let category: Category
    let note: String?
    let transactionType: TransactionType
    
    var dateParsed: String {
        date.formatted(.dateTime.day().month().year())
    }
    
    var signedAmount: Double {
        transactionType == .credit ? amount : -amount
    }
    
    var month: String {
        date.formatted(.dateTime.year().month(.wide))
    }
    
    var yearMonthDate: Date {
        let components = Calendar.current.dateComponents([.year, .month], from: date)
        return Calendar.current.date(from: components)!
    }
}

enum TransactionType: String {
    case debit
    case credit
}

extension TransactionEntity {
    func toDomain() -> Transaction {
        Transaction(
            id: Int(id),
            date: date,
            amount: amount,
            category: Category(
                id: Int(categoryId),
                name: categoryName,
                icon: categoryIcon
            ),
            note: note,
            transactionType: TransactionType(rawValue: transactionTypeRaw) ?? .debit
        )
    }
}
