//
//  WikipediaResult.swift
//  BucketList
//
//  Created by BÙI TIẾN DŨNG on 11/6/25.
//

import Foundation

struct WikipediaResult: Decodable {
    let query: Query
}

struct Query: Decodable {
    let pages: [String: Page]
}

struct Page: Decodable, Comparable, Equatable, Identifiable {
    
    enum CodingKeys: String, CodingKey {
        case id = "pageid"
        case title
        case thumbnail
        case terms
    }
    
    let id: Int
    let title: String
    let thumbnail: Thumbnail?
    let terms: Term?
    
    var description: String {
        terms?.description.first ?? "No more description here."
    }
    
    var thumbnailURL: URL? {
        URL(string: thumbnail?.source ?? "")
    }
    
    static func < (lhs: Page, rhs: Page) -> Bool {
        lhs.title < rhs.title
    }
    
    static func == (lhs: Page, rhs: Page) -> Bool {
        lhs.id == rhs.id
    }
}

struct Thumbnail: Decodable {
    let source: String
    let width: Int
    let height: Int
}

struct Term: Decodable {
    let description: [String]
}
