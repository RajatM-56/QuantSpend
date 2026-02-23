import SwiftUI

struct TransactionRow: View {
    
    let transaction: Transaction   // ← MUST be Transaction
    
    var body: some View {
        HStack(spacing: 16) {
            
            ZStack {
                Circle()
                    .fill(Color.appIcon.opacity(0.2))
                    .frame(width: 44, height: 44)
                
                Image(systemName: transaction.category.icon)
                    .foregroundColor(Color.appIcon)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                
                Text(transaction.note ?? transaction.category.name)
                    .font(.headline)
                
                Text(transaction.category.name)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Text(transaction.dateParsed)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Text("₹\(transaction.signedAmount, specifier: "%.2f")")
                .fontWeight(.semibold)
                .foregroundColor(
                    transaction.transactionType == .credit
                    ? .blue
                    : .primary
                )
        }
        .padding(.vertical, 8)
    }
}
