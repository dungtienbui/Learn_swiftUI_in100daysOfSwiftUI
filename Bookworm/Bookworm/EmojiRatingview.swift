//
//  EmojiRatingview.swift
//  Bookworm
//
//  Created by BÙI TIẾN DŨNG on 30/3/25.
//

import SwiftUI

struct EmojiRatingview: View {
    let rating: Int

    var body: some View {
        switch rating {
        case 1:
            Text("🙁")
        case 2:
            Text("🥱")
        case 3:
            Text("😕")
        case 4:
            Text("😊")
        default:
            Text("🤯")
        }
    }
}

//#Preview {
//    EmojiRatingview(rating: 3)
//}
