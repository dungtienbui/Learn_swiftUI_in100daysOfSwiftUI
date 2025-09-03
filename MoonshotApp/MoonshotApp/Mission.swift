//
//  Mission.swift
//  MoonshotApp
//
//  Created by BÙI TIẾN DŨNG on 20/3/25.
//

import Foundation

struct Mission: Codable, Identifiable {
    
    struct Crew: Codable {
        let name: String
        let role: String
    }
    
    let id: Int
    let launchDate: Date?
    let description: String
    let crew: [Crew]
    
    var displayName: String {
        return "Apollo \(id)"
    }
    
    var image: String {
        return "apollo\(id)"
    }
    
    var dateFormatted: String {
        return launchDate?.formatted(date: .abbreviated, time: .omitted) ?? "N/A"
    }
}
