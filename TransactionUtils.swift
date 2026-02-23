func getTransactionsByMonth(transactions: [Transaction]) -> TransactionGroup {
    guard !transactions.isEmpty else { return [:] }

    let sortedTransactions = transactions.sorted {
        $0.yearMonthDate > $1.yearMonthDate
    }

    let grouped = Dictionary(grouping: sortedTransactions) {
        $0.month
    }

    return grouped
}

func getCategoryExpenseTotals(from entities: [TransactionEntity]) -> [CategoryChartData] {
    
    let transactions = entities.map { $0.toDomain() }
    
    let expenseTransactions = transactions.filter { $0.transactionType == .debit }
    
    let grouped = Dictionary(grouping: expenseTransactions) { $0.category.name }
    
    return grouped.map { key, value in
        CategoryChartData(
            categoryName: key,
            total: value.reduce(0) { $0 + $1.amount }
        )
    }
    .sorted { $0.total > $1.total }
}
