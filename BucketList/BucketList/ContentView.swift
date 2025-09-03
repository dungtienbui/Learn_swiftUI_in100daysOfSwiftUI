//
//  ContentView.swift
//  BucketList
//
//  Created by BÙI TIẾN DŨNG on 10/6/25.
//

import MapKit
import SwiftUI

struct ContentView: View {

    @State private var viewModel: ViewModel = .init()
    
    var body: some View {
        NavigationStack {
            VStack {
                switch viewModel.authenticationStatus {
                case true:
                    ZStack {
                        MapReader { mapProxy in
                            Map(
                                initialPosition: viewModel.startMapCameraPosition
                            ) {
                                ForEach(viewModel.locations) { location in
                                    Annotation(
                                        location.name,
                                        coordinate: location.coordinate
                                    ) {
                                        Image(systemName: "star.circle")
                                            .resizable()
                                            .foregroundStyle(.red)
                                            .frame(width: 40, height: 40)
                                            .background(.white)
                                            .clipShape(.circle)
                                            .onLongPressGesture(
                                                minimumDuration: 0.1
                                            ) {
                                                viewModel.setSelectedLocation(
                                                    selectedLocation: location)
                                            }
                                    }

                                }
                            }
                            .mapStyle(
                                viewModel.mapMode == .standard
                                    ? MapStyle.standard : MapStyle.hybrid
                            )
                            .onTapGesture { position in
                                if let coordinate2D = mapProxy.convert(
                                    position, from: .local)
                                {
                                    viewModel.addNewLocation(at: coordinate2D)
                                }
                            }
                            .sheet(item: $viewModel.selectedLocation) {
                                location in
                                EditLocationView(location: location)
                            }
                        }

                        Button(
                            viewModel.mapMode == .standard
                                ? "Switch to satellite mode"
                                : "Switch to standard mode"
                        ) {
                            viewModel.changeMapMode()
                        }
                        .buttonStyle(.borderedProminent)
                        .position(
                            x: UIScreen.main.bounds.width / 2,
                            y: UIScreen.main.bounds.height - 100)
                    }
                case false:
                    Button("Unlock Places", systemImage: "hand.raised.square") {
                        viewModel.authenticate()
                    }
                }
            }
            .onAppear {
                viewModel.authenticate()
            }
            .navigationTitle("Bucket list")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

}

//#Preview {
//    ContentView()
//}
