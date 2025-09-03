//
//  ContentView.swift
//  WeSplit
//
//  Created by BÙI TIẾN DŨNG on 9/6/24.
//

import SwiftUI

struct ContentView: View {
    @State private var checkAmount = 0.0
    @State private var numberOfPeople = 2
    @State private var tipPercentage = 30 // in Int
    
    @FocusState private var amountIsFocused: Bool
    
//    let tipPercentages = [10, 15, 20, 25, 30, 0]
    
    var totalAmount: Double {
        let tipSelection = Double(tipPercentage) // 10, 15, 20, 25, 30, 0 in Double
        return (checkAmount * (1 + tipSelection / 100.0))
    }
    
    var totalPerPerson: Double {
        return totalAmount / Double(numberOfPeople)
    }
    
    var body: some View {
        NavigationStack{
            Form{
                Section{
                    TextField("Amount: ", value: $checkAmount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        .keyboardType(.decimalPad)
                        .focused($amountIsFocused)
                    
                    
                    Picker("Number of people", selection: $numberOfPeople) {
                        ForEach(2..<100, id: \.self) {
                            Text("\($0) people")
                        }
                    }.pickerStyle(.navigationLink)
                    
                }
                
                Section("How much do you want to tip?"){
                    Picker("Tip Percentage", selection: $tipPercentage) {
                        ForEach(Array(stride(from: 0, through: 100, by: 5)), id: \.self){
                            Text($0, format: .percent)
                        }
                    }.pickerStyle(.navigationLink)
                }
                
                Section("Total amount"){
                    Text(totalAmount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        .foregroundStyle(tipPercentage == 0 ? .red : .black)
                }
                
                
                Section("Total per people"){
                    Text(totalPerPerson, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                }
            }
            .navigationTitle("WeSplit")
            .toolbar {
                if amountIsFocused {
                    Button("Done") {
                        amountIsFocused = false
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
