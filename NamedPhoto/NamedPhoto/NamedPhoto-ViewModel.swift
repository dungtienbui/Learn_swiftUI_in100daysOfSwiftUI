//
//  NamedPhoto-ViewModel.swift
//  NamedPhoto
//
//  Created by BÙI TIẾN DŨNG on 13/6/25.
//

import Foundation
import LocalAuthentication
import MapKit

class NamedPhotoViewModel: ObservableObject {

    let directoryURL: URL = URL.documentsDirectory.appendingPathComponent("NamedPhoto")
    
    @Published private var currentPhotoItems: [PhotoItem] = []
    
    @Published private(set) var isUnlocked: Bool = false
    
    
    private var oldPhotoItems: [PhotoItem] = []
    
    private let locationFetcher = LocationFetcher()
    
    @Published private(set) var currentLocation: CLLocationCoordinate2D?
    
    var photoItems : [PhotoItem] {
        get {
            return currentPhotoItems + oldPhotoItems
        }
    }
    
    func addPhotoItem(newPhotoItem: PhotoItem) -> Void {
        currentPhotoItems.append(newPhotoItem)
    }
    
    func deletePhotoItem(at indexSet: IndexSet) -> Void {
        if indexSet.isEmpty {
            return
        }
        
        var deledteId: [UUID] = []
        
        for index in indexSet {
            deledteId.append(photoItems[index].id)
        }
        
        for id in deledteId {
            currentPhotoItems.removeAll { $0.id == id }
            oldPhotoItems.removeAll { $0.id == id }
        }
    }
    
    private func getPhotoItemsFromStorage() -> [PhotoItem] {
        
        if isUnlocked == false {
            print("User not authenticated. Can not load photo items. Returning empty array.")
            return []
        }
        
        do {
            let data = try Data(contentsOf: directoryURL)
            
            let decodedData = try JSONDecoder().decode([PhotoItem].self, from: data)
            
            return decodedData.sorted {
                $0.createdAt > $1.createdAt
            }
            
        } catch CocoaError.fileReadNoSuchFile {
            print("File read no such file")
            return []
        } catch CocoaError.fileNoSuchFile {
            print("file no such file")
            return []
        } catch {
            fatalError("Can not load photo items. Error : \(error)")
        }
    }
    
    func savePhotoItemsToStorage() -> Void {
        if isUnlocked == false {
            print("User not authenticated. Can not save photo items")
            return
        }
        
        do {
            let encodedData = try JSONEncoder().encode(photoItems)
            
            try encodedData.write(to: directoryURL, options: [.atomic, .completeFileProtection])
             
        } catch {
            fatalError("Can not save photo items. Error : \(error.localizedDescription)")
        }
    }
    
    
    func authenticate() async -> Void {
        var nsError: NSError?
        let authContext = LAContext()
        
        if authContext.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &nsError) {
            
            let reasonString = "Unclok to access your photos."
            
            authContext.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reasonString) { success, error in
                if success {
                    DispatchQueue.main.async {
                        self.isUnlocked = true
                        self.oldPhotoItems = self.getPhotoItemsFromStorage()
                        self.savePhotoItemsToStorage()
                    }
                } else {
                    print("Error authenticating. \(error != nil ? " Error: \(error!.localizedDescription)" : "No error description")")
                }
            }
            
        } else {
            // Not have biometrics
        }
        
    }
    
    func startLocationFetcher() -> Void {
        locationFetcher.start { location in
            self.currentLocation = location
        }
    }
}


