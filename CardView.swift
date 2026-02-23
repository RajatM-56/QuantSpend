import SwiftUI
import Charts

struct CardView: View {
    
    let debitData: [BalancePoint]
    let totalBalance: Double
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            Text(totalBalance, format: .currency(code: "INR"))
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding()
            
            Chart {
                
                ForEach(debitData) { point in
                    
                    AreaMark(
                        x: .value("Date", point.date),
                        y: .value("Debit", point.amount)
                    )
                    .interpolationMethod(.catmullRom)
                    .foregroundStyle(
                        LinearGradient(
                            colors: [
                                Color.red.opacity(0.5),
                                Color.red.opacity(0.1)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    
                    LineMark(
                        x: .value("Date", point.date),
                        y: .value("Debit", point.amount)
                    )
                    .interpolationMethod(.catmullRom)
                    .foregroundStyle(.red)
                    .lineStyle(StrokeStyle(lineWidth: 2))
                }
            }
            .chartXAxis(.hidden)
            .chartYAxis(.hidden)
            .frame(height: 160)
        }
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(color: Color.primary.opacity(0.15), radius: 10, x: 0, y: 5)
    }
}
