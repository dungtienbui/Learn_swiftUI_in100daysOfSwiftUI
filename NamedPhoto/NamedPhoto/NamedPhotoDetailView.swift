//
//  NamedPhotoDetailView.swift
//  NamedPhoto
//
//  Created by BÙI TIẾN DŨNG on 13/6/25.
//

import MapKit
import SwiftUI

struct NamedPhotoDetailView: View {
    
    var photoItem: PhotoItem
    
    init(photoItem: PhotoItem) {
        self.photoItem = photoItem
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                VStack(alignment: .leading) {
                    Text("Name: \(photoItem.name == "" ? "No name." : photoItem.name)")
                        .font(.headline)
                    
                    Text("Added at: \(photoItem.createdAt.formatted(date: .complete, time: .omitted))")
                        .font(.caption)
                        .italic()
                    
                    Text("Description: \(photoItem.description == "" ? "No description." : photoItem.description)")
                }
                .padding(.top, 10)
                
                if let uiImage = photoItem.photoUiImage {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                    
                } else {
                    ZStack {
                        Color(.lightGray)
                            .frame(width: 200, height: 200)
                            .padding()
                        
                        Text("Can't load image.")
                            .foregroundColor(.gray)
                            .font(.caption)
                            .multilineTextAlignment(.center)
                    }
                }
                
                if let photoLocation = photoItem.location {
                    VStack(alignment: .leading) {
                        Text("Photo location")
                        Map(coordinateRegion: .constant(.init(center: photoLocation, span: .init(latitudeDelta: 0.01, longitudeDelta: 0.01))), interactionModes: [.zoom], annotationItems: [UserLocation(coordinate: photoLocation)]) { item in
                            MapAnnotation(coordinate: item.coordinate) {
                                VStack(alignment: .center) {
                                    Text(photoItem.name)
                                        .font(.caption)
                                        .fontWeight(.light)
                                        .frame(width: 100)
                                        .lineLimit(1)
                                        .overlay {
                                            Capsule()
                                                .strokeBorder(.gray, lineWidth: 0.5)
                                        }
                                    Image(systemName: "location.fill")
                                        .foregroundColor(.blue)
                                }
                            }
                        }
                        .frame(height: 300)
                        .padding()
                        .overlay {
                            RoundedRectangle(cornerRadius: 5)
                                .strokeBorder(Color.gray.opacity(0.3), lineWidth: 3)
                        }

                    }
                    .padding(.top)
                }
            }
            .padding(.horizontal, 12)
        }
        .navigationBarTitle("Photo details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem() {
                if let uiImage = photoItem.photoUiImage {
                    let subject = Text("Share named photo.")
                    let message = Text("Description: \(photoItem.description != "" ? photoItem.description : "No description")")
                    
                    
                    ShareLink(item: Image(uiImage: uiImage), subject: subject, message: message, preview: SharePreview("Share \(photoItem.name) photo.", image: Image(uiImage: uiImage)))
                } else {
                    ShareLink(item: "A wrong happened while trying to Share link. Error: Can't loading image.")
                }
            }
        }
    }
}

//#Preview {
//    NamedPhotoDetailView()
//}
