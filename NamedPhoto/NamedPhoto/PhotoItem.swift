//
//  PhotoItem.swift
//  NamedPhoto
//
//  Created by BÙI TIẾN DŨNG on 12/6/25.
//

import Foundation
import MapKit
import UIKit


struct PhotoItem: Identifiable, Codable, Comparable, Hashable {
    var id: UUID
    var name: String
    var description: String
    var photo: Data
    var createdAt: Date
    
    var latitude: Double?
    var longitude: Double?
    
    var location : CLLocationCoordinate2D? {
        if let latitude = latitude, let longitude = longitude  {
            return CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
        } else {
            return nil
        }
        
    }
    
    var photoUiImage: UIImage? {
        return UIImage(data: photo)
    }
    
    
    init(id: UUID, name: String, description: String, photo: Data, createdAt: Date, photoLocation: CLLocationCoordinate2D? = nil) {
        self.id = id
        self.name = name
        self.description = description
        self.photo = photo
        self.createdAt = createdAt
        
        if let location = photoLocation {
            self.latitude = location.latitude
            self.longitude = location.longitude
        }
    }
    
    static func < (lhs: PhotoItem, rhs: PhotoItem) -> Bool {
        return lhs.name < rhs.name
    }
    
    // ???
    static func == (lhs: PhotoItem, rhs: PhotoItem) -> Bool {
        return lhs.id == rhs.id
    }
}
