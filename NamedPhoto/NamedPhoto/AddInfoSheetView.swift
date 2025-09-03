//
//  AddInfoSheetView.swift
//  NamedPhoto
//
//  Created by BÙI TIẾN DŨNG on 12/6/25.
//

import MapKit
import SwiftUI



struct UserLocation: Identifiable {
    let id = UUID()
    let coordinate: CLLocationCoordinate2D
}

struct AddInfoSheetView: View {

    @Environment(\.dismiss) var dismiss

    @EnvironmentObject var sharedViewModel: NamedPhotoViewModel

    @Binding var imageData: Data?

    init(imageData: Binding<Data?>) {
        self._imageData = imageData
    }

    @State private var name: String = ""
    @State private var description: String = ""

    var isValidForm: Bool {
        !name.isEmpty && isValidImage

    }

    var isValidImage: Bool {
        guard let data = imageData else {
            return false
        }

        guard UIImage(data: data) != nil else {
            return false
        }

        return true
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Info") {
                    TextField("Name", text: $name)

                    TextField("Description", text: $description)
                }

                Section("Location") {
                    if let currentLocation = sharedViewModel.currentLocation {
                        Map(coordinateRegion: .constant(.init(center: currentLocation, span: .init(latitudeDelta: 0.01, longitudeDelta: 0.01))), interactionModes: [.zoom], annotationItems: [UserLocation(coordinate: currentLocation)]) { item in
                            MapAnnotation(coordinate: item.coordinate) {
                                VStack(alignment: .center) {
                                    Text(name)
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
                        .frame(height: 400)
                    } else {
                        Button("Start Tracking Location", systemImage: "location.circle") {
                            sharedViewModel.startLocationFetcher()
                        }
                    }
                }

                Section("Photo") {
                    if let data = imageData {
                        if let uitImage = UIImage(data: data) {
                            Image(uiImage: uitImage)
                                .resizable()
                                .scaledToFit()
                        } else {
                            ErrorView(
                                title: "Error", message: "Invalid image data")
                        }
                    } else {
                        ErrorView(title: "Error", message: "Not image data")
                    }

                }
            }
            .interactiveDismissDisabled()
            .navigationBarTitle("Add Info")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        savePhoto()
                    }
                    .disabled(!isValidForm)
                }

                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", role: .cancel) {
                        dismiss()
                    }
                }
            }
        }
    }

    func savePhoto() {

        if isValidForm == false {
            return
        }

        guard let data = imageData else {
            fatalError("No image data")
        }

        guard UIImage(data: data) != nil else {
            fatalError("Invalid image data")
        }
        
        let photoItem = PhotoItem(
            id: UUID(), name: name, description: description, photo: data,
            createdAt: Date(), photoLocation: sharedViewModel.currentLocation)
        
        sharedViewModel.addPhotoItem(newPhotoItem: photoItem)
        sharedViewModel.savePhotoItemsToStorage()

        dismiss()
    }

    struct ErrorView: View {

        let title: String
        let message: String

        init(title: String, message: String) {
            self.title = title
            self.message = message
        }

        var body: some View {
            VStack {
                Text(title)
                    .font(.headline)
                Text(message)
            }
            .frame(
                minWidth: 200, maxWidth: .infinity, minHeight: 100,
                maxHeight: 300,
                alignment: .init(horizontal: .center, vertical: .center)
            )
            .padding()
            .border(Color.gray)
        }
    }
}
//#Preview {
//    AddInfoSheetView()
//}
