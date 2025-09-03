//
//  Book.swift
//  Bookworm
//
//  Created by BÙI TIẾN DŨNG on 30/3/25.
//

import SwiftData
import Foundation

@Model
class Book {
    var title: String
    var author: String
    var genre: String
    var review: String
    var rating: Int
    var dateAdded: Date = Date.now

    static let genres = [
        "General", "Fantasy", "Horror", "Kids", "Mystery", "Poetry", "Romance", "Thriller"
    ]
    
    static let maxRating: Int = 5
    
    init(title: String, author: String, genre: String, review: String, rating: Int) {
        self.title = title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Unknown Book" : title
        self.author = author.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Anonymous" : author
        self.genre = Self.genres.contains(genre) ? genre : "General"
        self.review = review.trimmingCharacters(in: .whitespacesAndNewlines)
        self.rating = min(max(rating, 1), Self.maxRating)
    }
    
    func updateBook(title: String, author: String, genre: String, review: String, rating: Int) {
        self.title = title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Unknown Book" : title
        self.author = author.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Anonymous" : author
        self.genre = Self.genres.contains(genre) ? genre : "General"
        self.review = review.trimmingCharacters(in: .whitespacesAndNewlines)
        self.rating = min(max(rating, 1), Self.maxRating)
    }
}
