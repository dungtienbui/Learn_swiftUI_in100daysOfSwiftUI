//
//  ContentView.swift
//  Instafilter
//
//  Created by BÙI TIẾN DŨNG on 1/4/25.
//

// CoreImage -> it is a image recipe, NOT a pixel image.
// Type of date CoreImage manipulating is CIImage
import CoreImage
import CoreImage.CIFilterBuiltins
import PhotosUI
import StoreKit
import SwiftUI

struct CustomEmptyStateView: View {
    let title: String
    let message: String
    let image: Image?
    let buttonAction: (() -> Void)?
    let buttonTitle: String?

    init(
        title: String, message: String, image: Image? = nil,
        buttonAction: (() -> Void)? = nil, buttonTitle: String? = nil
    ) {
        self.title = title
        self.message = message
        self.image = image
        self.buttonAction = buttonAction
        self.buttonTitle = buttonTitle
    }

    var body: some View {
        VStack(spacing: 10) {
            if let image {
                image
                    .padding(.bottom)
            }

            Text(title)
                .font(.headline)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Text(message)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            if let action = buttonAction, let title = buttonTitle {
                Button(action: action) {
                    Text(title)
                        .font(.body)
                        .padding(.vertical, 8)
                        .padding(.horizontal, 20)
                        .background(Capsule().fill(Color.accentColor))
                        .foregroundColor(.white)
                }
                .padding(.top, 10)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.clear)
    }
}

struct ContentView: View {

    @State private var intensity: Float = 0.5
    @State private var scale: Float = 1.0
    @State private var radius: Float = 0.0

    @State private var selectedImage: Image?
    @State private var photoPickerItem: PhotosPickerItem?
    @State private var isShowFilterPicker = false

    @State private var beginImage: CIImage?

    let context = CIContext()
    @State private var currentFilter: CIFilter = CIFilter.sepiaTone()

    var body: some View {
        NavigationStack {

            Spacer()

            if let selectedImage {
                selectedImage
                    .resizable()
                    .scaledToFit()
            }
            
            Spacer()

            PhotosPicker(selection: $photoPickerItem, matching: .images) {
                if selectedImage != nil {
                    // Nội dung của PhotosPicker (nhãn nút)
                    Text("Change photo")
                        .font(.body)  // Font cơ bản, có thể điều chỉnh
                        .fontWeight(.medium)  // Làm chữ đậm hơn một chút
                        .foregroundStyle(.primary)  // Màu chữ chính
                        .padding(.vertical, 10)  // Padding trên dưới
                        .padding(.horizontal, 20)  // Padding trái phải
                        .background(
                            Capsule()
                                .fill(Color.accentColor.opacity(0.1))
                        )
                        .overlay(
                            Capsule()
                                .stroke(Color.primary, lineWidth: 0.5)  // Viền dày hơn một chút
                        )
                } else {
                    if #available(iOS 17.0, *) {
                        ContentUnavailableView(
                            "No picture", systemImage: "photo.badge.plus",
                            description: Text("Tap to import a photo"))
                    } else {
                        CustomEmptyStateView(
                            title: "No picture",
                            message: "Tap to import a photo",
                            image: Image(.photoBadgePlus))
                    }
                }
            }
            .buttonStyle(.plain)
            .onChange(of: photoPickerItem) { newValue in
                loadPhoto()
            }
            
            Spacer()
            
            Spacer()

            if selectedImage != nil {

                VStack(spacing: 5) {
                    if currentFilter.inputKeys.contains(kCIInputIntensityKey) {
                        HStack {
                            Text("Intensity")
                            Slider(value: $intensity, in: 0...1)
                                .onChange(of: intensity) { newValue in
                                    applyFilter()
                                }
                        }
                    }

                    if currentFilter.inputKeys.contains(kCIInputScaleKey) {
                        HStack {
                            Text("Scale")
                            Slider(value: $scale, in: 1...10)
                                .onChange(of: scale) { newValue in
                                    applyFilter()
                                }
                        }
                    }

                    if currentFilter.inputKeys.contains(kCIInputRadiusKey) {
                        HStack {
                            Text("raidus")
                            Slider(value: $radius, in: 0...20)
                                .onChange(of: radius) { newValue in
                                    applyFilter()
                                }
                        }
                    }

                }
            }

            Spacer()

            HStack {
                Button("Choose filter", action: showConfirmationDialog)
                    .disabled(selectedImage == nil)
                Spacer()
                if #available(iOS 16, *) {
                    if let selectedImage {
                        ShareLink(
                            item: selectedImage,
                            subject: Text("Image from Instafilter"),
                            message: Text("Share this image!"),
                            preview: SharePreview(
                                "Instafilter image", image: selectedImage))
                    }
                }
            }

            .navigationTitle("InstaFilter")
            .confirmationDialog(
                "Choose filter", isPresented: $isShowFilterPicker
            ) {
                ConfirmDialogView(currentFilter: $currentFilter)
                    .onChange(
                        of: currentFilter,
                        perform: { newValue in
                            currentFilter.setValue(
                                beginImage, forKey: kCIInputImageKey)
                            applyFilter()
                        })
            }

        }
        .padding([.horizontal, .bottom])
    }

    func showConfirmationDialog() {
        isShowFilterPicker = true
    }

    func loadPhoto() {
        Task {
            // get and load image (in Data.self form) through PhotosPickerItem
            guard
                let imageData = try await photoPickerItem?.loadTransferable(
                    type: Data.self)
            else { return }

            // convert date to UIImage
            guard let uiImage = UIImage(data: imageData) else { return }

            // convert UIImage to CIImage
            // ???Why must we convert?? => Because we use CI Filter in CoreImage
            beginImage = CIImage(image: uiImage)

            // set the input image for currenctFilter (a specific CI Filter) by keyPath kCIInputImageKey
            // We can set directly with currentFilter.imputImage but using setValue help to safety from crash because Core Image filters have a dedicated inputImage property
            currentFilter.setValue(beginImage, forKeyPath: kCIInputImageKey)

            // run the function to apply some values of filter on the image
            applyFilter()
        }
    }

    func applyFilter() {

        // get input key of filter value in current CIFilter
        let inputKeys = currentFilter.inputKeys

        // set value to CIFilter. We try if current CIFilter has a key, we will use setValue method to set value into the property related with the key matched
        // we have only a filterValue state so we must manipulate it into a right value
        if inputKeys.contains(kCIInputIntensityKey) {
            currentFilter.setValue(intensity, forKey: kCIInputIntensityKey)
        }
        if inputKeys.contains(kCIInputRadiusKey) {
            currentFilter.setValue(radius, forKey: kCIInputRadiusKey)
        }
        if inputKeys.contains(kCIInputScaleKey) {
            currentFilter.setValue(scale, forKey: kCIInputScaleKey)
        }

        // get output image from filter after set the filter value
        guard let outputImage = currentFilter.outputImage else { return }

        // convert output image: CIImage -> CGImage
        guard
            let cgImage = context.createCGImage(
                outputImage, from: outputImage.extent)
        else { return }

        // convert CGImage -> UIImage
        let uiImage = UIImage(cgImage: cgImage)

        // Create a SwiftUI image and set into selectedImage state in order to show in screen
        selectedImage = Image(uiImage: uiImage)
    }
}

struct ConfirmDialogView: View {

    @AppStorage("filterCount") var filterCount = 0
    @Environment(\.requestReview) var requestReview

    @Binding var currentFilter: CIFilter

    var body: some View {
        Button("Crystallize") {
            setFilter(CIFilter.crystallize())
        }

        Button("Edges") {
            setFilter(CIFilter.edges())
        }

        Button("Gaussian Blur") {
            setFilter(CIFilter.gaussianBlur())
        }

        Button("Pixellate") {
            setFilter(CIFilter.pixellate())
        }

        Button("Sepia Tone") {
            setFilter(CIFilter.sepiaTone())
        }

        Button("Unsharp Mask") {
            setFilter(CIFilter.unsharpMask())
        }

        Button("Vignette") {
            setFilter(CIFilter.vignette())
        }

        Button("Color Control") {
            setFilter(CIFilter.colorControls())
        }

        Button("Lanczos Resampling") {
            setFilter(CIFilter.lanczosScaleTransform())
        }

        Button("Gloom") {
            setFilter(CIFilter.gloom())
        }

        Button("Cancel", role: .cancel) {}

    }

    func setFilter(_ filter: CIFilter) {
        currentFilter = filter

        filterCount += 1

        if filterCount >= 3 {
            requestReview()
            filterCount = 0
        }
    }
}

//#Preview {
//    ContentView()
//}
