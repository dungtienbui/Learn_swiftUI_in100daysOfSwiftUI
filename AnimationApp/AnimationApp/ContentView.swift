//
//  ContentView.swift
//  AnimationApp
//
//  Created by BÙI TIẾN DŨNG on 16/6/24.
//

import Foundation
import SwiftUI


struct CornerRotateModifier: ViewModifier {
    let amount: Double
    let anchor: UnitPoint

    func body(content: Content) -> some View {
        content
            .rotationEffect(.degrees(amount), anchor: anchor)
            .clipped()
    }
}

extension AnyTransition {
    static var pivot1: AnyTransition {
        .modifier(
            active: CornerRotateModifier(amount: -90, anchor: .topLeading),
            identity: CornerRotateModifier(amount: 0, anchor: .topLeading)
        )
    }
    
    static var pivot2: AnyTransition {
        .modifier(
            active: CornerRotateModifier(amount: 0, anchor: .topLeading),
            identity: CornerRotateModifier(amount: -90, anchor: .topLeading)
        )
    }
}


struct ContentView: View {
    @State private var isShowingRed = false
    @State private var isOpa = 1.0

    var body: some View {
        ZStack {
            
            Rectangle()
                .fill(.blue)
                .frame(width: 200, height: 200)
                .opacity(isOpa)
            
            
            if !isShowingRed {
                Rectangle()
                    .fill(.red)
                    .frame(width: 200, height: 200)
                    .transition(.pivot2)
            }
          
            if isShowingRed {
                Rectangle()
                    .fill(.red)
                    .frame(width: 200, height: 200)
                    .transition(.pivot1)
            }

        }
        .onTapGesture {
            withAnimation(.linear(duration: 0.55)) {
                isShowingRed.toggle()
                withAnimation(.easeIn(duration: 0.5)){
                    if isShowingRed {
                        isOpa = 0.5
                    }else{
                        isOpa = 1.0
                    }
                }
            }
        }
    }
}



#Preview {
    ContentView()
}
