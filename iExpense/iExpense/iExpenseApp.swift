//
//  iExpenseApp.swift
//  iExpense
//
//  Created by BÙI TIẾN DŨNG on 16/3/25.
//

import SwiftUI

@main
struct iExpenseApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: ExpenseItem.self)
    }
}
