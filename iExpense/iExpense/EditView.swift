//
//  EditView.swift
//  iExpense
//
//  Created by BÙI TIẾN DŨNG on 21/3/25.
//

import SwiftUI

struct EditView: View {
    @Environment(\.dismiss) var dismiss
    
    @State private var isPresentedAlert: Bool = false
    
    @Bindable var item: ExpenseItem
    
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $item.name)
                
                Picker("Type", selection: $item.type) {
                    ForEach(ExpenseItem.ItemType, id: \.self) { itemType in
                        Text(itemType)
                    }
                }
                
                TextField("Price", value: $item.price, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                    .keyboardType(.decimalPad)
                
                DatePicker("Added on date", selection: $item.dateAdded, displayedComponents: .date)
            }
            .navigationTitle("Edit Expense")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(action: {
                        dismiss()
                    }) {
                        Text("Save")
                    }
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
