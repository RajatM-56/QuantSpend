import SwiftUI

struct TransactionList: View {
    
    var transactionsList: [TransactionEntity] = []
    
    var body: some View {
        
        // 🔥 Convert Core Data → Domain
        let domainTransactions = transactionsList.map { $0.toDomain() }
        
        VStack {
            List {
                ForEach(
                    Array(getTransactionsByMonth(transactions: domainTransactions)),
                    id: \.key
                ) { month, transactions in
                    
                    Section {
                        ForEach(transactions) { transaction in
                            TransactionRow(transaction: transaction)
                        }
                    } header: {
                        Text(month)
                    }
                    .listSectionSeparator(.hidden)
                }
            }
        }
        .navigationTitle("Transactions")
        .navigationBarTitleDisplayMode(.inline)
    }
}
