import SwiftUI

struct RecentTransactionList: View {
    
    let transactions: [TransactionEntity]
    
    var body: some View {
        
        // Convert CoreData → Domain
        let domainTransactions = transactions.map { $0.toDomain() }
        
        VStack(alignment: .leading, spacing: 16) {
            
            // Header
            HStack {
                Text("Recent Transactions")
                    .font(.headline)
                    .bold()
                
                Spacer()
                
                NavigationLink {
                    TransactionList(transactionsList: transactions)
                } label: {
                    HStack(spacing: 4) {
                        Text("See All")
                        Image(systemName: "chevron.right")
                    }
                    .foregroundStyle(Color.appIcon)
                }
            }
            
            // Grouped Card
            VStack(spacing: 0) {
                
                ForEach(domainTransactions.prefix(5)) { transaction in
                    
                    TransactionRow(transaction: transaction)
                    
                    if transaction.id != domainTransactions.prefix(5).last?.id {
                        Divider()
                            .padding(.leading, 72)
                    }
                }
            }
            .padding()
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .shadow(color: Color.primary.opacity(0.15), radius: 10, x: 0, y: 5)
        }
    }
}
