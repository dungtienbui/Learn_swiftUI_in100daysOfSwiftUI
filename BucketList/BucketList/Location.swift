//
//  Location.swift
//  BucketList
//
//  Created by BÙI TIẾN DŨNG on 11/6/25.
//

import Foundation
import MapKit

struct Location: Codable, Identifiable, Equatable {
    var id: UUID
    var name: String
    var description: String
    var latitude: Double
    var longitude: Double
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    init(name: String = "New location", description: String = "Description of new location", coordinate: CLLocationCoordinate2D)
    {
        self.id = UUID()
        self.name = name
        self.description = description
        self.latitude = coordinate.latitude
        self.longitude = coordinate.longitude
    }

    #if DEBUG
        static let sampleLocation: Location = .init(
            name: "Hanoi", description: "The capital of Vietnam",
            coordinate: CLLocationCoordinate2D(
                latitude: 21.0278, longitude: 105.8342))

    #endif
    
    static func ==(lhs: Location, rhs: Location) -> Bool {
        lhs.id == rhs.id
    }
}
