//
//  AddBookView.swift
//  Bookworm
//
//  Created by BÙI TIẾN DŨNG on 30/3/25.
//

import SwiftData
import SwiftUI

struct AddBookView: View {
    
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var modelContext

    @State var isShowingBookInvalid: Bool = false
    @State var alertMessage = ""
    
    @State var title: String = ""
    @State var author: String = ""
    @State var genre: String = Book.genres[0]
    @State var review: String = ""
    @State var rating: Int = 3
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    VStack(alignment: .leading) {
                        TextField("Name of book", text: $title)
                        if title.isEmpty && !alertMessage.isEmpty {
                            Text("Please enter a book name.")
                                .font(.footnote)
                                .foregroundStyle(.red)
                        }
                    }
                    TextField("Athor's book", text: $author)

                    Picker("Genre", selection: $genre) {
                        ForEach(Book.genres, id: \.self) {
                            Text($0)
                        }
                    }
                }
                
                Section {
                    TextEditor(text: $review)
                    RatingView(rating: $rating, maxRating: Book.maxRating, offImage: Image(systemName: "star"))
                }
                
                Section {
                    Button("Save") {
                        let titleChecked = self.title.trimmingCharacters(in: .whitespacesAndNewlines)
                        if titleChecked.isEmpty {
                            isShowingBookInvalid = true
                            alertMessage = "Book name is required!"
                            return
                        }
                        
                        let newBook = Book(title: titleChecked, author: author, genre: genre, review: review, rating: rating)
                        modelContext.insert(newBook)
                        dismiss()
                        
                    }
                }
            }
            .navigationTitle("Add book")
            .alert("Ooh! Can not save this book", isPresented: $isShowingBookInvalid) {
                Button("Close", role: .cancel) {}
            } message: {
                Text(alertMessage)
            }
        }
    }
}

//#Preview {
//    AddBookView()
//}
