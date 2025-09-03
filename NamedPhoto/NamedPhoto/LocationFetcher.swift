//
//  LocationFetcher.swift
//  NamedPhoto
//
//  Created by BÙI TIẾN DŨNG on 13/6/25.
//

import CoreLocation
import Foundation

class LocationFetcher: NSObject, CLLocationManagerDelegate {
    let manager = CLLocationManager()
    var lastKnownLocation: CLLocationCoordinate2D?
    
    /// Gọi mỗi khi vị trí thay đổi
    var onUpdate: ((CLLocationCoordinate2D) -> Void)?

    override init() {
        super.init()
        manager.delegate = self
        onUpdate = nil
    }

    func start(_ onLocationUpdateCallback: ((CLLocationCoordinate2D) -> Void)? = nil) {
        manager.requestWhenInUseAuthorization()
        manager.startUpdatingLocation()
        onUpdate = onLocationUpdateCallback
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let coordinate = locations.first?.coordinate {
            lastKnownLocation = coordinate
            onUpdate?(coordinate)
        }
    }
}
