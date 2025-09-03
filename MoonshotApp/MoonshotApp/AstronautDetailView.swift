//
//  AstronautDetailView.swift
//  MoonshotApp
//
//  Created by BÙI TIẾN DŨNG on 20/3/25.
//

import SwiftUI

struct AstronautDetailView: View {
    let astronaut: Astronaut
    
    
    var body: some View {
            ScrollView(.vertical) {
                VStack(alignment: .leading) {
                    
                    Image(astronaut.image)
                        .resizable()
                        .scaledToFit()
                    
                    Text(astronaut.description)
                        .padding()
                }
                .padding(.vertical)
                
            }
            .scrollIndicators(.hidden)
            .background(.darkBackground)
            .navigationTitle(astronaut.name)
            .navigationBarTitleDisplayMode(.inline)
            .preferredColorScheme(.dark)
            .toolbarBackground(.ultraThinMaterial, for: .navigationBar)
            .toolbarBackground(.automatic, for: .navigationBar)
    }
}
//
//#Preview {
//    let astronauts: [String: Astronaut] = Bundle.main.decode("astronauts.json")
//    AstronautDetailView(astronaut: astronauts["grissom"]!)
//        .preferredColorScheme(.dark)
//}
