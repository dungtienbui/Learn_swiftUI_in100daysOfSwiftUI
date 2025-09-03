//
//  ContentView.swift
//  iExpense
//
//  Created by BÙI TIẾN DŨNG on 16/3/25.
//

import SwiftData
import SwiftUI

struct ContentView: View {

    @State private var titleText: String = "iExpense"

    @State private var showingAddItemView = false

    @State private var sortOrder = [
        SortDescriptor(\ExpenseItem.name),
        SortDescriptor(\ExpenseItem.price, order: .reverse),
        SortDescriptor(\ExpenseItem.dateAdded, order: .reverse),
        SortDescriptor(\ExpenseItem.type),
    ]

    @State private var filterItemsByType = "ALL"

    var body: some View {
        NavigationStack {
            ExpenseItemsView(
                itemsOfType: filterItemsByType, sortOrder: sortOrder
            )
            .navigationTitle($titleText)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Menu {
                        NavigationLink {
                            AddView()
                                .navigationBarBackButtonHidden()
                        } label: {
                            Button("Add") {
                                showingAddItemView = true
                            }
                        }
                        
                        EditButton()
                    } label: {
                        Image(systemName: "ellipsis.circle")
                    }
                    
                }

                ToolbarItem(placement: .topBarTrailing) {
                    
                    Menu {
                        Section("Filter") {
                            Picker("Select type", selection: $filterItemsByType) {
                                ForEach(ExpenseItem.ItemType, id: \.self) {
                                    Text("Show \($0)")
                                        .tag($0)
                                }
                                
                                Text("Show all")
                                    .tag("ALL")
                            }
                        }
                        
                        Section("Sort"){
                            Picker("Order by", selection: $sortOrder) {
                                Text("Sort by name")
                                    .tag([
                                        SortDescriptor(\ExpenseItem.name),
                                        SortDescriptor(\ExpenseItem.price, order: .reverse),
                                        SortDescriptor(\ExpenseItem.dateAdded, order: .reverse),
                                        SortDescriptor(\ExpenseItem.type),
                                    ])
                                
                                Text("Sort by price")
                                    .tag([
                                        SortDescriptor(\ExpenseItem.price, order: .reverse),
                                        SortDescriptor(\ExpenseItem.name),
                                        SortDescriptor(\ExpenseItem.dateAdded, order: .reverse),
                                        SortDescriptor(\ExpenseItem.type),
                                    ])
                                
                                Text("Sort by date")
                                    .tag([
                                        SortDescriptor(\ExpenseItem.dateAdded, order: .reverse),
                                        SortDescriptor(\ExpenseItem.name),
                                        SortDescriptor(\ExpenseItem.price, order: .reverse),
                                        SortDescriptor(\ExpenseItem.type),
                                        
                                    ])
                            }
                        }
                    } label: {
                        Image(systemName: "line.horizontal.3.decrease.circle")
                    }

                }
            }
        }

    }

}

//#Preview {
//    ContentView()
//}
