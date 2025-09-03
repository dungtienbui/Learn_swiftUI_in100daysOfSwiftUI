//
//  ContentView.swift
//  NamedPhoto
//
//  Created by BÙI TIẾN DŨNG on 12/6/25.
//

import SwiftUI
import PhotosUI
import MapKit

struct ContentView: View {
    
    @EnvironmentObject var sharedViewModel: NamedPhotoViewModel
    
    @State private var selectedPhotoFromLibrary : PhotosPickerItem?
    
    @State private var selectedImageData: Data?
    
    @State private var isShowingSheet: Bool = false
    
    @State private var isShowConfirmDelete: Bool = false
    
    @State private var callBackDelete: (() -> Void)?
    
    var imageView: Image? {
        if let data = selectedImageData {
            let uiImage = UIImage(data: data)!
            return Image(uiImage: uiImage)
        } else {
            return nil
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                List{
                    ForEach(sharedViewModel.photoItems, id: \.id) { photoItem in
                        NavigationLink(value: photoItem) {
                            PhotoItemRowView(photoItem: photoItem)
                        }
                    }
                    .onDelete { indexSet in
                        isShowConfirmDelete = true
                        callBackDelete = {
                            sharedViewModel.deletePhotoItem(at: indexSet)
                            sharedViewModel.savePhotoItemsToStorage()
                        }
                    }
                    
                    if sharedViewModel.photoItems.isEmpty && sharedViewModel.isUnlocked {
                        Text("Not had any photos yet.")
                            .font(.headline)
                            .foregroundStyle(.gray)
                    } else if !sharedViewModel.isUnlocked {
                        Text("Please unlock your device to access photos from your device library.")
                            .font(.headline)
                            .foregroundStyle(.gray)
                    }
                }
                .navigationDestination(for: PhotoItem.self) { photoItem in
                    NamedPhotoDetailView(photoItem: photoItem)
                }
                
                if !sharedViewModel.isUnlocked {
                    VStack {
                        Button("Access Library", systemImage: "lock.square") {
                            Task {
                                await sharedViewModel.authenticate()
                            }
                        }
                        .padding()
                        
                        VStack(alignment: .leading) {
                            Text("All actions will be lost!")
                                .font(.caption)
                                .foregroundStyle(.primary)
                            Text("Your change will be saved automatically once you unlock your library.")
                                .font(.caption2)
                                .italic()
                                .foregroundStyle(.secondary)
                        }
                        .padding()
                    }
                    .padding(.vertical)
                }
            }
            .alert("Are you sure you want to delete this photo?", isPresented: $isShowConfirmDelete, presenting: callBackDelete, actions: { callBack in
                Button("Delete", role: .destructive) {
                    isShowConfirmDelete = false
                    callBack()
                }
                Button("No", role: .cancel) {
                    isShowConfirmDelete = false
                }
            })
            .sheet(isPresented: $isShowingSheet) {
                AddInfoSheetView(imageData: $selectedImageData)
                
            }
            .navigationTitle("Named photos")
            .toolbar {
                ToolbarItem {
                    if #available(iOS 17.0, *) {
                        PhotosPicker(selection: $selectedPhotoFromLibrary, matching: .images) {
                            Text("Add photo")
                        }
                        .onChange(of: selectedPhotoFromLibrary) {
                            Task {
                                await loadImageFromLibrary()
                            }
                        }
                    } else {
                        PhotosPicker(selection: $selectedPhotoFromLibrary, matching: .images) {
                            Label("Add", systemImage: "plus")
                        }
                        .onChange(of: selectedPhotoFromLibrary) { _ in
                            Task {
                                await loadImageFromLibrary()
                            }
                        }
                    }

                }
            }
        }
        .onAppear {
            if !sharedViewModel.isUnlocked {
                Task {
                    await sharedViewModel.authenticate()
                }
            }
        }
    }
    
    func loadImageFromLibrary() async -> Void {
        do {
            if let data = try await selectedPhotoFromLibrary?.loadTransferable(type: Data.self) {
                self.selectedImageData = data
                
                isShowingSheet = true
            } else {
                print("Result of load transferable is nil")
            }
        } catch {
            fatalError("Can not load image from library. Error : \(error.localizedDescription)")
        }
    }
    

    struct PhotoItemRowView: View {
        let photoItem: PhotoItem

        var body: some View {
            HStack(alignment: .top) {
                if let uiImage = photoItem.photoUiImage {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 80)
                } else {
                    ZStack {
                        Color(.lightGray)
                            .frame(width: 100, height: 80)
                        Text("Can't load image.")
                            .foregroundColor(.gray)
                            .font(.caption)
                            .multilineTextAlignment(.center)
                    }
                }
                
                VStack(alignment: .leading) {
                    Text(photoItem.name)
                        .font(.headline)
                    Text(photoItem.description)
                        .font(.subheadline)
                        .italic()
                        .lineLimit(3)
                }
            }
        }
    }
}




//#Preview {
//    ContentView()
//}
