//
//  HobbyModel.swift
//  Favorites
//
//

struct HobbyModel: Identifiable, Favoritable {
    let id: Int
    let hobbyName: String
    let hobbyIcon: String
    var isFavorite: Bool

    var searchableText: String {
        return hobbyName
    }
}

