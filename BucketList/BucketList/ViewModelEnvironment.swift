//
//  ViewModel.swift
//  BucketList
//
//  Created by BÙI TIẾN DŨNG on 11/6/25.
//

import Foundation
import LocalAuthentication
import MapKit

@Observable
class ViewModelEnvironment {

    private(set) var isUnlocked: Bool = false

    private let saveLocationDirectoryURL = URL.documentsDirectory.appending(
        path: "SaveLocationPath.txt")

    private(set) var locations: [Location] = []

    init() {
        do {
            let data = try Data(contentsOf: saveLocationDirectoryURL)
            self.locations = try JSONDecoder().decode(
                [Location].self, from: data)
        } catch {
            print("Error loading locations: \(error)")
            self.locations = []
        }
    }

    func addLocation(at coordinate: CLLocationCoordinate2D) {
        let newLocation = Location(coordinate: coordinate)
        self.locations.append(newLocation)
        self.saveLocations()
    }

    func updateLocation(at oldLocation: Location, into newLocation: Location) {
        if let index = self.locations.firstIndex(of: oldLocation) {
            self.locations[index] = newLocation
            self.saveLocations()
        }
    }

    func saveLocations() {
        do {
            let data = try JSONEncoder().encode(self.locations)
            try data.write(
                to: saveLocationDirectoryURL,
                options: [.atomic, .completeFileProtection])
        } catch {
            print("Error saving locations: \(error)")
        }
    }

    func authenticate() {
        var nsError: NSError?
        let authenticationContext = LAContext()

        if authenticationContext.canEvaluatePolicy(
            .deviceOwnerAuthenticationWithBiometrics, error: &nsError)
        {
            let reason = "Unlock your locations"

            authenticationContext.evaluatePolicy(
                .deviceOwnerAuthenticationWithBiometrics,
                localizedReason: reason
            ) { success, error in
                if success {
                    self.isUnlocked = true
                    
                } else {
                }
            }
        } else {

        }
    }
    
    static let sharedViewModelEnvironment = ViewModelEnvironment()
}
