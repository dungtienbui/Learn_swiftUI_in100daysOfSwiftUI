//
//  EditLocationView-ViewModel.swift
//  BucketList
//
//  Created by BÙI TIẾN DŨNG on 11/6/25.
//

import Foundation

extension EditLocationView {
    
    @Observable
    class ViewModel {
        
        let location: Location
        
        private let viewModelEnvironment: ViewModelEnvironment = ViewModelEnvironment.sharedViewModelEnvironment
        
        enum LoadingState {
            case loading, loaded, failed
        }
        
        var name: String
        var description: String
        
        private(set) var loadingState = LoadingState.loading
        private(set) var pages : [Page]  = []
        
        init(location: Location) {
            self.location = location
            self.name = location.name
            self.description = location.description
        }
        
        
        func saveChangeLocation() -> Void {
            var newLocation = location
            newLocation.name = name
            newLocation.description = description
            
            viewModelEnvironment.updateLocation(at: location, into: newLocation)
        }
        
        func loadNearbyPlace() async -> Void {
            
            loadingState = .loading
            
            let urlString = "https://en.wikipedia.org/w/api.php?ggscoord=\(location.latitude)%7C\(location.longitude)&action=query&prop=coordinates%7Cpageimages%7Cpageterms&colimit=50&piprop=thumbnail&pithumbsize=500&pilimit=50&wbptterms=description&generator=geosearch&ggsradius=10000&ggslimit=50&format=json"
            
            guard let url = URL(string: urlString) else {
                print("Bad URL: \(urlString)")
                loadingState = .failed
                return
            }
            
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                
                let decodedData = try JSONDecoder().decode(WikipediaResult.self, from: data)
                
                pages = decodedData.query.pages.values.sorted()
                
                loadingState = .loaded
                
            } catch {
                print(error.localizedDescription)
                loadingState = .failed
            }
        }
    }
}
