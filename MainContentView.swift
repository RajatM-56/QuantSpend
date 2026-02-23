import SwiftUI
import CoreData
import Charts

@available(iOS 17.0, *)
struct MainContentView: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    
    @FetchRequest(
        entity: TransactionEntity.entity(),
        sortDescriptors: [
            NSSortDescriptor(key: "date", ascending: false)
        ]
    )
    private var transactions: FetchedResults<TransactionEntity>
    
    @State private var showAddTransaction: Bool = false

    private var debitChartData: [BalancePoint] {
        transactions
            .map { $0.toDomain() }
            .filter { $0.transactionType == .debit }
            .sorted { $0.date < $1.date }
            .map { transaction in
                BalancePoint(
                    date: transaction.date,
                    amount: transaction.amount
                )
            }
    }


    private var totalBalance: Double {
        transactions
            .map { $0.toDomain() }
            .reduce(0) { $0 + $1.signedAmount }
    }

    
    private func monthlyTotal(for type: TransactionType) -> Double {
        let calendar = Calendar.current
        let now = Date()
        
        return transactions
            .map { $0.toDomain() }
            .filter {
                $0.transactionType == type &&
                calendar.isDate($0.date, equalTo: now, toGranularity: .month)
            }
            .reduce(0) { $0 + $1.amount }
    }
    
    
    var body: some View {
        NavigationView {
            ZStack(alignment: .bottomTrailing) {
                
                if transactions.isEmpty {
                    
                    VStack(spacing: 16) {
                        Image(systemName: "tray")
                            .font(.system(size: 50))
                            .foregroundColor(.gray.opacity(0.6))
                        
                        Text("No transactions yet")
                            .font(.title3)
                            .fontWeight(.semibold)
                        
                        Text("Tap the + button to add your first expense.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding()
                    
                } else {
                    
                    ScrollView {
                        VStack(alignment: .leading, spacing: 24) {
                            
                            Text("Monthly Overview")
                                .font(.title)
                                .bold()
                            
                            // Combined Debit + Credit Card
                            CardView(
                                debitData: debitChartData,
                                totalBalance: totalBalance
                            )

                            
                            ChartCard {
                                CategoryDonutChartView(
                                    data: getCategoryExpenseTotals(
                                        from: Array(transactions)
                                    )
                                )
                            }
                            
                            RecentTransactionList(
                                transactions: Array(transactions)
                            )
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                    }
                }
                
                Button(action: {
                    showAddTransaction = true
                }) {
                    Circle()
                        .fill(Color.buttonBackground)
                        .frame(width: 60, height: 60)
                        .overlay(
                            Image(systemName: "plus")
                                .font(.title2.bold())
                                .foregroundColor(Color.appIcon)
                        )
                        .shadow(color: Color.primary.opacity(0.15), radius: 10, x: 0, y: 5)
                }
                .padding(.trailing, 20)
                .padding(.bottom, 30)
            }
            .background(Color.appBackground)
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $showAddTransaction) {
                AddTransactionView()
                    .environment(\.managedObjectContext, viewContext)
            }
        }
        .navigationViewStyle(.stack)
    }
}
