//
//  UserSchema.swift
//  FaceFriends
//
//  Created by BÙI TIẾN DŨNG on 9/6/25.
//

import Foundation

struct Friend: Codable {
    var id: String
    var name: String
}

struct User: Codable {
    var id: String
    var isActive: Bool
    var name: String
    var email: String
    var address: String
    var age: Int
    var about: String
    var company: String
    var registered: Date
    var tags: [String]
    var friends: [Friend]
    
    static let sampleUser: User = User(id: "1", isActive: true, name: "Tiến Dũng Bùi", email: "tien.dung.bui@gmail.com", address: "123", age: 22, about: "Hello World", company: "FaceFriends", registered: Date(), tags: ["swift", "ios"], friends: [])
    
    static let sampleNotInfoUser: User = User(id: "0", isActive: false, name: "N/A", email: "N/A", address: "N/A", age: 0, about: "N/A", company: "N/A", registered: Date(timeIntervalSince1970: .zero), tags: [], friends: [])
}
