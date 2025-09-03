//
//  ExpenseItemsView.swift
//  iExpense
//
//  Created by BÙI TIẾN DŨNG on 30/3/25.
//

import SwiftData
import SwiftUI

struct ExpenseItemsView: View {
    @Environment(\.modelContext) var modelContext
    @Query var expenseItems: [ExpenseItem]
    
    var body: some View {
        
        if expenseItems.isEmpty {
            VStack {
                Text("No items found.")
                    .font(.headline)
                Text("Add your item by tapping the manage items button.")
            }
            
        }
        
        List {
            ForEach(expenseItems) { item in
                NavigationLink {
                    EditView(item: item)
                        .navigationBarBackButtonHidden()
                } label: {
                    ExpenseRowView(item: item)
                }
            }
            .onDelete(perform: removeItems)
        }
    }
    
    init(itemsOfType itemType: String, sortOrder: [SortDescriptor<ExpenseItem>]) {
        if ExpenseItem.ItemType.contains(itemType) {
            _expenseItems = Query(filter: #Predicate<ExpenseItem> { item in
                return item.type == itemType
            }, sort: sortOrder)
        } else {
            _expenseItems = Query(sort: sortOrder)
        }
    }
    
    func removeItems(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(expenseItems[index])
        }
    }
}

struct ExpenseRowView : View {
    let item : ExpenseItem
    
    var body: some View {
        HStack{
            VStack(alignment: .leading) {
                Text(item.name)
                    .font(.title2.bold())
                Text(item.type)
                    .font(.caption)
            }
            Spacer()
            
            VStack (alignment: .trailing){
                let usdPrice = convertCurrency(amount: item.price, from: Locale.current.currency?.identifier ?? "USD", to: "USD") ?? 0
                
                let textPriceColor : Color = usdPrice > 100.0 ? .red : usdPrice > 10.0 ? .yellow : .blue
                
                Text(item.price, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundStyle(textPriceColor)
                                
                Text(item.dateAdded.formatted(date: .abbreviated, time: .omitted))
                    .font(.caption)
            }
        }
    }
    
    func convertCurrency(amount: Double, from: String, to: String) -> Double? {
        // Giả lập danh sách tỷ giá hối đoái (tỷ giá tham khảo)
        let exchangeRates: [String: Double] = [
            "USD": 1.0,
            "VND": 25000.0, // 1 USD = 25,000 VND
            "EUR": 1.1,
            "JPY": 150.0
        ]
        
        // Kiểm tra xem tỷ giá có tồn tại không
        guard let fromRate = exchangeRates[from], let toRate = exchangeRates[to] else {
            print("Không tìm thấy tỷ giá cho \(from) hoặc \(to)")
            return nil
        }
        
        // Chuyển đổi tiền tệ
        let convertedAmount = amount * (toRate / fromRate)
        return convertedAmount
    }
}

//#Preview {
//    ExpenseItemsView()
//}
