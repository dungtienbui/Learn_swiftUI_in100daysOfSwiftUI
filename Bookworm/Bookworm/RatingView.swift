//
//  RatingView.swift
//  Bookworm
//
//  Created by BÙI TIẾN DŨNG on 30/3/25.
//

import SwiftUI

struct RatingView: View {
    @Binding var rating: Int
    
    var label = ""
    var maxRating: Int = 5
    
    var offImage: Image?
    var onImage = Image(systemName: "star.fill")
    
    var offColor = Color.gray
    var onColor = Color.yellow
    
    var body: some View {
        HStack {
            if label.isEmpty == false {
                Text(label)
            }
            
            ForEach(1 ..< (maxRating + 1), id: \.self) { number in
                Button {
                    self.rating = number
                } label: {
                    getImage(for: number)
                        .foregroundStyle(self.rating >= number ? self.onColor : self.offColor)
                }
            }
        }
        .buttonStyle(.plain)
    }
    
    func getImage(for number: Int) -> Image {
        if number <= rating {
            return onImage
        } else {
            return offImage ?? onImage
        }
    }
}

//#Preview {
//    RatingView(rating: .constant(3), offImage: Image(systemName: "star"))
//}
