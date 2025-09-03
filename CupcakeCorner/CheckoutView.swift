//
//  CheckoutView.swift
//  CupcakeCorner
//
//  Created by BÙI TIẾN DŨNG on 27/3/25.
//

import SwiftUI

struct CheckoutView: View {

    var order: Order
    
    @State private var showingConfirmation = false
    @State private var confirmationMessage = ""
    
    var body: some View {
        ScrollView {
            VStack {
                AsyncImage(
                    url: URL(string: "https://hws.dev/img/cupcakes@3x.jpg"),
                    scale: 3
                ) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(height: 233)

                Text(
                    "Your total is \(order.cost, format: .currency(code: "USD"))"
                )
                .font(.title)

                Button("Place Order", action: {
                    Task(operation: placeOrder)
                })
                    .padding()
            }
        }
        .navigationTitle("Check out")
        .navigationBarTitleDisplayMode(.inline)
        .scrollBounceBehavior(.basedOnSize)
        .alert("Thank you!", isPresented: $showingConfirmation) {
            Button("OK") {}
        } message: {
            Text(!confirmationMessage.isEmpty ? confirmationMessage : "Your order has been placed!")
        }
    }
    
    
    func placeOrder() async {
        guard let dataEncoded = try? JSONEncoder().encode(order) else {
            print("Can't encode the order data!")
            return
        }
        
        let url = URL(string: "https://reqres.in/api/cupcakes")!
        var request = URLRequest(url: url)
        request.setValue("application/json", forHTTPHeaderField: "Content-type")
        request.httpMethod = "POST"
        
        do {
            let (data, _) = try await URLSession.shared.upload(for: request, from: dataEncoded)
            
            let decodedOrder = try JSONDecoder().decode(Order.self, from: data)
            confirmationMessage = "Your order for \(decodedOrder.quantity)x \(Order.types[decodedOrder.type].lowercased()) cupcakes is on its way!"
            showingConfirmation = true
        } catch {

            confirmationMessage = "There is a failure: \(error.localizedDescription)"
            showingConfirmation = true
            
            print("Check out failed: \(error.localizedDescription)")
        }
        
    }
}

//#Preview {
//    CheckoutView(order: Order())
//}
