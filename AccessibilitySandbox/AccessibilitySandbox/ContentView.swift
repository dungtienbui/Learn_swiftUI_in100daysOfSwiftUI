//
//  ContentView.swift
//  AccessibilitySandbox
//
//  Created by BÙI TIẾN DŨNG on 11/6/25.
//

import SwiftUI

struct ContentView: View {
    
    let pictures = [
        "ales-krivec-15949",
        "character",
        "galina-n-189483",
        "kevin-horstmann-141705",
        "nicolas-tissot-335096"
    ]
    
    let labels: [String] = [
        "Tulips",
        "A character",
        "Frozen tree buds",
        "Sun flower",
        "Fireworks"
    ]
    
    @State private var selectedPictureIndex: Int = Int.random(in: 0..<4)
    
    @State private var value: Int = 10
    
    var body: some View {
        VStack {
            Button {
                selectedPictureIndex = Int.random(in: 0..<4)
            } label: {
                Image(pictures[selectedPictureIndex])
                    .resizable()
                    .scaledToFit()
            }
            .accessibilityLabel(labels[selectedPictureIndex])
            .accessibilityHint("Click this image button to change the picture")
            
            VStack(spacing: 10) {
                Text("This is the picture about ")
                    .font(.caption)
                Text(labels[selectedPictureIndex])
                    .font(.caption)
                    .italic()
            }
            .accessibilityElement()
            .accessibilityLabel("This is the picture about \(labels[selectedPictureIndex])")
            
            Text("Some images for you to try")
                .accessibilityHidden(true)
            
            VStack(spacing: 10) {
                Text("Value: \(value)")
                
                Button("Increment") {
                    value += 1
                }
                
                Button("Decrement") {
                    value -= 1
                }
            }
            .accessibilityElement()
            .accessibilityLabel("Value: ")
            .accessibilityValue(String(value))
            .accessibilityAdjustableAction { direction in
                switch direction {
                case .increment:
                    value += 1
                case .decrement:
                    value -= 1
                    
                default:
                    print("Not supported!")
                }
            }
        }
        .padding()
    }
}

//#Preview {
//    ContentView()
//}
