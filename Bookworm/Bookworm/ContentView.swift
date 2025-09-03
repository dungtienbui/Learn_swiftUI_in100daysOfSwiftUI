//
//  ContentView.swift
//  Bookworm
//
//  Created by BÙI TIẾN DŨNG on 30/3/25.
//

import SwiftData
import SwiftUI

struct ContentView: View {
    @State var isPresentedSheet: Bool = false
    
    @Environment(\.modelContext) var modelContext
    @Query(sort: [
        SortDescriptor(\Book.author, order: .forward),
        SortDescriptor(\Book.rating, order: .reverse)
    ]) var books: [Book]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(books) { book in
                    NavigationLink(value: book) {
                        HStack {
                            EmojiRatingview(rating: book.rating)
                                .font(.largeTitle)
                            
                            VStack(alignment: .leading) {
                                Text(book.title)
                                    .font(.headline.bold())
                                    .foregroundStyle(book.rating == 1 ? .red : book.rating == Book.maxRating ? .blue : .primary)
                                
                                Text(book.author)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
                .onDelete(perform: deleteBook)
            }
            .navigationTitle("Book worm")
            .navigationDestination(for: Book.self) { book in
                BookDetailView(book: book)
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    EditButton()
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add book", systemImage: "plus") {
                        isPresentedSheet = true
                    }
                }
                
            }
            .sheet(isPresented: $isPresentedSheet) {
                AddBookView()
            }
        }
        
    }
    
    func deleteBook(at offsets: IndexSet) {
        for offset in offsets {
            modelContext.delete(books[offset])
        }
    }
}
//
//#Preview {
//    ContentView()
//}
