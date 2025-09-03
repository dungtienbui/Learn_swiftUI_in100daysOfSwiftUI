//
//  ExpenseItem.swift
//  iExpense
//
//  Created by BÙI TIẾN DŨNG on 30/3/25.
//

import Foundation
import SwiftData


@Model
class ExpenseItem {
    var name: String
    var type: String
    var price: Double
    var dateAdded: Date
    
    static let ItemType = ["Personal", "Business", "Other"]
    
    init(name: String, type: String, price: Double, dateAdded: Date) {
        self.name = name
        self.type = type
        self.price = price
        self.dateAdded = dateAdded
    }
}
