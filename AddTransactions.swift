import SwiftUI
import CoreData

struct AddTransactionView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var amount: String = ""
    @State private var selectedType: TransactionType = .debit
    @State private var selectedCategory: Category = Category.groceries
    @State private var note: String = ""
    @State private var date: Date = Date()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                
                // Transaction Type
                Picker("Type", selection: $selectedType) {
                    Text("Debit").tag(TransactionType.debit)
                    Text("Credit").tag(TransactionType.credit)
                }
                .pickerStyle(.segmented)
                
                // Amount
                VStack(alignment: .leading, spacing: 8) {
                    Text("Amount")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    TextField("₹0.00", text: $amount)
                        .keyboardType(.decimalPad)
                        .font(.system(size: 36, weight: .bold))
                }
                
                // Category Picker
                VStack(alignment: .leading, spacing: 8) {
                    Text("Category")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Menu {
                        ForEach(Category.all, id: \.id) { category in
                            Button {
                                selectedCategory = category
                            } label: {
                                Label(category.name, systemImage: category.icon)
                            }
                        }
                    } label: {
                        HStack {
                            RoundedRectangle(cornerRadius: 20, style: .continuous)
                                .fill(Color.appIcon.opacity(0.3))
                                .frame(width: 34, height: 34)
                                .overlay {
                                    Image(systemName: selectedCategory.icon)
                                            .font(.system(size: 14, weight: .semibold))
                                            .foregroundStyle(Color.appIcon)
                                }
                            Text(selectedCategory.name)
                            Spacer()
                            
                            Image(systemName: "chevron.down")
                                .foregroundColor(.secondary)
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(Color.appIcon)
                    }
                }
                
                // Date
                DatePicker("Date",
                           selection: $date,
                           displayedComponents: .date)
                    .datePickerStyle(.compact)
                
                // Note
                VStack(alignment: .leading, spacing: 8) {
                    Text("Note (Optional)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    TextField("Description", text: $note)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                }
                
                Spacer()
            }
            .padding()
            .navigationTitle("New Transaction")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveTransaction()                    }
                    .disabled(Double(amount) == nil)
                }
            }
        }
    }
    
    private func saveTransaction() {
        guard let parsedAmount = Double(amount) else { return }

        let entity = TransactionEntity(context: viewContext)
        entity.id = Int64(Int.random(in: 1000...9999))
        entity.date = date
        entity.amount = parsedAmount
        entity.categoryId = Int64(selectedCategory.id)
        entity.categoryName = selectedCategory.name
        entity.categoryIcon = selectedCategory.icon
        entity.note = note.isEmpty ? nil : note
        entity.transactionTypeRaw = selectedType.rawValue

        do {
            try viewContext.save()
            dismiss()   // ← move dismiss HERE
        } catch {
            print("Failed to save:", error)
        }
    }

}

#Preview {
    let controller = PersistenceController.shared
        
        return AddTransactionView()
            .environment(\.managedObjectContext,
                          controller.container.viewContext)
}
