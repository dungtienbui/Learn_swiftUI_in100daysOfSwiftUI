//
//  MissionView.swift
//  MoonshotApp
//
//  Created by BÙI TIẾN DŨNG on 20/3/25.
//

import SwiftUI

struct MissionView: View {
    
    struct CrewMember {
        let role: String
        let astronaut: Astronaut
    }
    
    let mission: Mission
    let crewMembers: [CrewMember]
    
    var body: some View {
            ScrollView(.vertical, showsIndicators: false) {
                VStack {
                    if #available(iOS 17.0, *) {
                        Image(mission.image)
                            .resizable()
                            .scaledToFit()
                            .containerRelativeFrame(.horizontal) { width, axit in
                                width * 0.6
                            }
                    } else {
                        // Fallback on earlier versions
                        Image(mission.image)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: UIScreen.main.bounds.width * 0.6)
                    }
                    
                    let Formatter: DateFormatter = {
                        let formatter = DateFormatter()
                        formatter.dateFormat = "dd MMMM yyyy"
                        return formatter
                    }()
                    
                    
                    Text(mission.launchDate != nil ? Formatter.string(from: mission.launchDate!) : "N/A")
                        .padding(.top, 2)
                    
                    Divider()
                        .frame(height: 2)
                        .background(.lightBackground)
                        .padding(.vertical)
                    
                    
                    VStack(alignment: .leading) {
                        Text("Mission Highlights")
                            .font(.title.bold())
                            .padding(.bottom, 5)
                        
                        Text(mission.description)
                    }
                    
                    Divider()
                        .frame(height: 2)
                        .background(.lightBackground)
                        .padding(.vertical)
                    
                    
                    VStack(alignment: .leading) {
                        Text("Crews")
                            .font(.title.bold())
                            .padding(.bottom, 5)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 30) {
                                ForEach(crewMembers, id: \.astronaut.name) {member in
                                    NavigationLink {
                                        AstronautDetailView(astronaut: member.astronaut)
                                    } label: {
                                        Image(member.astronaut.image)
                                            .resizable()
                                            .frame(width: 110, height: 75)
                                            .clipShape(.capsule)
                                            .overlay {
                                                Capsule()
                                                    .strokeBorder(.white, lineWidth: 1, antialiased: true)
                                            }
                                        
                                        VStack(alignment: .leading) {
                                            Text(member.astronaut.name)
                                                .foregroundStyle(.white)
                                                .font(.headline.weight(.semibold))
                                            
                                            Text(member.role)
                                                .foregroundStyle(.gray)
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                .padding()
            }
            .background(Color.darkBackground)
            .navigationTitle(mission.displayName)
            .navigationBarTitleDisplayMode(.inline)
            .preferredColorScheme(.dark)
            .toolbarBackground(.ultraThinMaterial, for: .navigationBar)
            .toolbarBackground(.automatic, for: .navigationBar)
    }
    
    init(mission: Mission, astronauts: [String : Astronaut]) {
        self.mission = mission
        
        self.crewMembers = self.mission.crew.map { member in
            if let astronaut = astronauts[member.name] {
                return CrewMember(role: member.role, astronaut: astronaut)
            } else {
                fatalError("Missing astronaut name \(member.name)")
            }
        }
    }
}

//#Preview {
//    let astronauts: [String: Astronaut] = Bundle.main.decode("astronauts.json")
//    let missions: [Mission] = Bundle.main.decode("missions.json")
//    
//    MissionView(mission: missions[3], astronauts: astronauts)
//        .preferredColorScheme(.dark)
//}
