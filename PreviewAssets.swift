//
//  PreviewAssets.swift
//  ExpenseTrackerApp
//
//  Created by GEU on 17/02/26.
//

import Foundation

struct BalancePoint: Identifiable {
    let id = UUID()
    let date: Date
    let amount: Double
}

let sampleData: [BalancePoint] = [
    .init(date: .now.addingTimeInterval(-86400 * 6), amount: 120),
    .init(date: .now.addingTimeInterval(-86400 * 5), amount: 300),
    .init(date: .now.addingTimeInterval(-86400 * 4), amount: 320),
    .init(date: .now.addingTimeInterval(-86400 * 3), amount: 320),
    .init(date: .now.addingTimeInterval(-86400 * 2), amount: 320),
    .init(date: .now.addingTimeInterval(-86400 * 1), amount: 320),
    .init(date: .now, amount: 991)
]

let previewData: [Transaction] = []
