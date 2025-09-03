//
//  AddView.swift
//  iExpense
//
//  Created by BÙI TIẾN DŨNG on 16/3/25.
//

import SwiftData
import SwiftUI

struct AddView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var modelContext
    
    @State private var isPresentedAlert: Bool = false
    
    @State private var name: String = ""
    @State private var type: String = ExpenseItem.ItemType[0]
    @State private var price: Double = 0.0
    @State private var dateAdded: Date = .now
    
    private var isValidExpenseItem: Bool {
        !name.isEmpty
    }
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $name)
                
                Picker("Type", selection: $type) {
                    ForEach(ExpenseItem.ItemType, id: \.self) { itemType in
                        Text(itemType)
                    }
                }
                
                TextField("Price", value: $price, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                    .keyboardType(.decimalPad)
                
                DatePicker("Added on date", selection: $dateAdded, displayedComponents: .date)
                
            }
            .navigationTitle("Add Expense")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(action: {
                        let expenseItem = ExpenseItem(name: name, type: type, price: price, dateAdded: dateAdded)
                        modelContext.insert(expenseItem)
                        dismiss()
                    }) {
                        Text("Add")
                    }
                    .disabled(!isValidExpenseItem)
                }
                
                ToolbarItem(placement: .cancellationAction) {
                    Button(role: .cancel, action: { isPresentedAlert = true }, label: { Text("Cancel") })
                    .alert("The modify is not saved.", isPresented: $isPresentedAlert) {
                        Button("Yes", role: .destructive) { dismiss() }
                        Button("No", role: .cancel) { }
                    } message: {
                        Text("Do you want to cancel?")
                    }
                }
                
            }
        }
    }
}

//#Preview {
//    AddView()
//}
