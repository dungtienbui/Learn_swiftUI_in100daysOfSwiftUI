//
//  EditLocationView.swift
//  BucketList
//
//  Created by BÙI TIẾN DŨNG on 11/6/25.
//

import SwiftUI

struct NearbyItemVew: View {
    var page: Page
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("\(page.title)")
                    .font(.headline)
                + Text(": ")
                + Text("\(page.description)")
                    .italic()
            }
            .lineLimit(3)
            
            if let thumbnailUrl = page.thumbnailURL {
                ScrollView(.horizontal) {
                    AsyncImage(url: thumbnailUrl) { phase in
                        if let image = phase.image {
                            image
                                .resizable()
                                .scaledToFit()
                        } else if phase.error != nil {
                            Text("There was an error loading the image.")
                        } else {
                            ProgressView()
                        }
                    }
                    .frame(height: 200)
                    .padding(.bottom)
                }
            }
        }
    }
}

struct EditLocationView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var viewModel: ViewModel
    
    init(location: Location) {
        viewModel = .init(location: location)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Place name:", text: $viewModel.name)
                    
                    TextField("Description:", text: $viewModel.description)
                }
                
                
                Section("Nearby places...") {
                    switch viewModel.loadingState {
                    case .loading:
                            Text("Loading...")
                    case .loaded:
                        ForEach(viewModel.pages) { page in
                            NearbyItemVew(page: page)
                        }
                    case .failed:
                        Text("Failed to load nearby places. Please try later!")
                    }
                }
            }
            .navigationTitle("Place details")
            .toolbar {
                ToolbarItem {
                    Button("Save") {
                        viewModel.saveChangeLocation()
                        dismiss()
                    }
                }
            }
            .task {
                await viewModel.loadNearbyPlace()
            }
        }
    }
    
    
}
