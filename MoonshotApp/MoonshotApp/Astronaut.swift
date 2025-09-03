//
//  Astronaut.swift
//  MoonshotApp
//
//  Created by BÙI TIẾN DŨNG on 20/3/25.
//

import Foundation

struct Astronaut : Codable, Identifiable {
    let id: String
    let name: String
    let description: String
    
    var image: String {
        return id
    }
}


