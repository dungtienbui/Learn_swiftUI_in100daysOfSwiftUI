//
//  ContentView.swift
//  BetterRest
//
//  Created by BÙI TIẾN DŨNG on 14/6/24.
//

import CoreML
import SwiftUI

struct ContentView: View {
    
    @State private var wakeUp = Self.defaultWakeTime
    @State private var sleepAmount = 8.0
    @State private var coffeeAmount = 2
    
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var showingAlert = false
    
    static var defaultWakeTime : Date {
        var componentDate = DateComponents()
        componentDate.hour = 7
        componentDate.minute = 0
        
        return Calendar.current.date(from: componentDate) ?? .now
    }
    
    var theIdealBedTime: String {
        do{
//            The MLModel train with csv file in some fields below
//        “wake”: when the user wants to wake up. This is expressed as the number of seconds from midnight, so 8am would be 8 hours multiplied by 60 multiplied by 60, giving 28800.
//        “estimatedSleep”: roughly how much sleep the user wants to have, stored as values from 4 through 12 in quarter increments.
//        “coffee”: roughly how many cups of coffee the user drinks per day.
            
            let config = MLModelConfiguration()
            let model = try SleepCalculator(configuration: config)
            
            let componentDate = Calendar.current.dateComponents([.hour, .minute], from: wakeUp)
            let hour = (componentDate.hour ?? 0) * 60 * 60
            let minute = (componentDate.minute ?? 0) * 60
            
            let prediction = try model.prediction(input: .init(wake: Double(hour + minute), estimatedSleep: Double(sleepAmount), coffee: Double(coffeeAmount)))
            
            let sleepTime = wakeUp - prediction.actualSleep

            return sleepTime.formatted(date: .omitted, time: .shortened)
            
        }catch{
            return "Sorry, there was a problem calculating your bedtime."
        }
    }
    
    var body: some View {
        NavigationStack{
            
            Form{
                
                Section("When do you want wake up?"){
                    DatePicker("Select a date", selection: $wakeUp, displayedComponents: .hourAndMinute)
                        .labelsHidden()
                }
                
                Section("Desired amount of sleep"){
                    Stepper("Sleep amount: \(sleepAmount.formatted()) hours", value: $sleepAmount, in: 4...12, step: 0.25)
                }
                
                Section("Daily coffee intake"){
                    Picker("Coffee amount: ^[\(coffeeAmount)](inflect: true)", selection: $coffeeAmount){
                        ForEach(1..<21, id: \.self){ number in
                            Text("\(number)")
                        }
                    }
                    
                }
                
                
                Section{
                    Text("\(theIdealBedTime)")
                        .font(.largeTitle)
                        .fontWeight(.black)
                } header: {
                    Text("The ideal bedtime is...")
                        .font(.title2)
                        
                }
                
                
            }
            
            
//            .alert(alertTitle, isPresented: $showingAlert, actions: {Button("OK", action: {})}, message: {Text(alertMessage)})
            
            
            
//            .toolbar{
//                Button("Calculate", action: calculateBedTime)
//            }
            
            
            
            .navigationTitle("Better rest")
        }
    }
    
    
//    func calculateBedTime() -> Void {
//        do{
////            The MLModel train with csv file in some fields below
////        “wake”: when the user wants to wake up. This is expressed as the number of seconds from midnight, so 8am would be 8 hours multiplied by 60 multiplied by 60, giving 28800.
////        “estimatedSleep”: roughly how much sleep the user wants to have, stored as values from 4 through 12 in quarter increments.
////        “coffee”: roughly how many cups of coffee the user drinks per day.
//            
//            let config = MLModelConfiguration()
//            let model = try SleepCalculator(configuration: config)
//            
//            let componentDate = Calendar.current.dateComponents([.hour, .minute], from: wakeUp)
//            let hour = (componentDate.hour ?? 0) * 60 * 60
//            let minute = (componentDate.minute ?? 0) * 60
//            
//            let prediction = try model.prediction(input: .init(wake: Double(hour + minute), estimatedSleep: Double(sleepAmount), coffee: Double(coffeeAmount)))
//            
//            let sleepTime = wakeUp - prediction.actualSleep
//            
//            alertTitle = "Your ideal bedtime is..."
//            alertMessage = sleepTime.formatted(date: .omitted, time: .shortened)
//            
//        }catch{
//            alertTitle = "Error"
//            alertMessage = "Sorry, there was a problem calculating your bedtime."
//        }
//
//        showingAlert = true
//    }
}

#Preview {
    ContentView()
}
