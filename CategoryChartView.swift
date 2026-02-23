//
//  CategoryChartView.swift
//  ExpenseTrackerApp
//
//  Created by GEU on 19/02/26.
//

import SwiftUI
import Charts

@available(iOS 17.0, *)
struct CategoryDonutChartView: View {
    
    let data: [CategoryChartData]
    
    @State private var animate = false
    
    var body: some View {
        Chart(data) { item in
            SectorMark(
                angle: .value("Amount", animate ? item.total : 0),
                innerRadius: .ratio(0.6),
                angularInset: 2
            )
            .foregroundStyle(by: .value("Category", item.categoryName))
        }
        .frame(height: 200)
        .chartLegend(position: .bottom)
        .onAppear {
            withAnimation(.easeOut(duration: 1.2)) {
                animate = true
            }
        }
    }
}
