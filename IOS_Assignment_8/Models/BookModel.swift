//
//  BookModel.swift
//  Favorites
//

import Foundation

struct BookModel: Identifiable, Favoritable {
    let id: Int
    let bookTitle: String
    let bookAuthor: String
    var isFavorite: Bool

    var searchableText: String {
        return bookTitle
    }
}
