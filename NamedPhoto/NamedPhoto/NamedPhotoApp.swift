//
//  NamedPhotoApp.swift
//  NamedPhoto
//
//  Created by BÙI TIẾN DŨNG on 12/6/25.
//

import SwiftUI

@main
struct NamedPhotoApp: App {
    
    @StateObject private var viewModel = NamedPhotoViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
        }
    }
}
