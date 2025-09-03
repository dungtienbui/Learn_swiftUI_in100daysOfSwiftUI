//
//  ContentView-ViewModel.swift
//  BucketList
//
//  Created by BÙI TIẾN DŨNG on 11/6/25.
//

import Foundation
import MapKit
import _MapKit_SwiftUI

extension ContentView {

    @Observable
    class ViewModel {
        
        private let viewModelEnvironment: ViewModelEnvironment = ViewModelEnvironment.sharedViewModelEnvironment
        
        /// The default start map camera location is in Ha Noi, Viet Nam.
        let startMapCameraPosition: MapCameraPosition =
            MapCameraPosition.region(
                MKCoordinateRegion(
                    center: CLLocationCoordinate2D(
                        latitude: 21.02838, longitude: 105.85373),
                    span: MKCoordinateSpan(latitudeDelta: 5, longitudeDelta: 5))
            )

        var selectedLocation: Location? = nil
        
        var authenticationStatus: Bool
        
        var locations: [Location]

        private(set) var mapMode = MapMode.standard
        
        init() {
            self.authenticationStatus = self.viewModelEnvironment.isUnlocked
            self.locations = self.viewModelEnvironment.locations
        }

        func setSelectedLocation(selectedLocation: Location) {
            self.selectedLocation = selectedLocation
        }
        
        func addNewLocation(at coordinate: CLLocationCoordinate2D) {
            self.viewModelEnvironment.addLocation(at: coordinate)
            
            self.locations = self.viewModelEnvironment.locations
        }
        
        
        func authenticate() {
            self.viewModelEnvironment.authenticate()
            self.authenticationStatus = viewModelEnvironment.isUnlocked
        }
        
        func changeMapMode() {
            switch self.mapMode {
            case .standard:
                self.mapMode = .hybrid
            case .hybrid:
                self.mapMode = .standard
            }
        }
        
        enum MapMode {
            case standard
            case hybrid
        }
    }
}
