//
//  ContentView.swift
//  MoonshotApp
//
//  Created by BÙI TIẾN DŨNG on 20/3/25.
//

import SwiftUI

struct GridLayout: View {

    let astronauts: [String: Astronaut]
    let missions: [Mission]

    let columns: [GridItem] = [
        GridItem(.adaptive(minimum: 150))
    ]

    var body: some View {
        ScrollView(.vertical) {
            LazyVGrid(columns: columns) {
                ForEach(missions) { mission in
                    NavigationLink {
                        MissionView(mission: mission, astronauts: astronauts)
                    } label: {
                        VStack {
                            Image(mission.image)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 100, height: 100)
                                .padding()

                            VStack {
                                Text("\(mission.displayName)")
                                    .font(.title)
                                    .foregroundStyle(.white)

                                Text(mission.dateFormatted)
                                    .font(.caption)
                                    .foregroundStyle(.gray, .opacity(0.7))
                            }
                            .padding(.vertical)
                            .frame(maxWidth: .infinity)
                            .background(.lightBackground)
                        }
                        .clipShape(.rect(cornerRadius: 10))
                        .overlay {
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(.lightBackground)
                        }
                    }
                }
            }
            .padding([.horizontal, .bottom])
        }
    }
}

struct ListLayout: View {
    let astronauts: [String: Astronaut]
    let missions: [Mission]

    var body: some View {
        List(missions) { mission in
            NavigationLink(
                destination: MissionView(
                    mission: mission, astronauts: astronauts)
            ) {
                HStack {
                    Image(mission.image)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 70, height: 70)
                        .padding(.trailing, 20)

                    VStack(alignment: .leading) {
                        Text(mission.displayName)
                            .font(.title)
                            .foregroundStyle(.white)

                        Text(mission.dateFormatted)
                            .font(.caption)
                            .foregroundStyle(.gray)
                            .opacity(0.7)
                    }
                }
            }
            .listRowBackground(
                Color.clear
                    .overlay {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.lightBackground)
                    }
            )
            .listRowSeparator(Visibility.hidden)
        }
        .listStyle(.plain)
        .frame(maxWidth: .infinity)
        .listRowSpacing(15)
        .padding(.horizontal)
        .scrollIndicators(ScrollIndicatorVisibility.hidden)

    }
}

struct ContentView: View {

    let astronauts: [String: Astronaut] = Bundle.main.decode("astronauts.json")
    let missions: [Mission] = Bundle.main.decode("missions.json")

    @State private var isGridLayout: Bool = false
    var body: some View {
        NavigationStack {
            Group {
                if isGridLayout {
                    GridLayout(astronauts: astronauts, missions: missions)
                } else {
                    ListLayout(astronauts: astronauts, missions: missions)
                }
            }
            .background(Color.darkBackground)
            .navigationTitle("Moonshots")
            .preferredColorScheme(.dark)

            .toolbar {
                Button("Change layout", systemImage: isGridLayout ? "line.3.horizontal" : "square.grid.2x2") {
                    isGridLayout.toggle()
                }
            }
        }
    }
}

//#Preview {
//    ContentView()
//}
