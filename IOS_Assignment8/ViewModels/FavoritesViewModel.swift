//
// FavoritesViewModel.swift : Favorites
//
// Copyright © 2025 Auburn University.
// All Rights Reserved.

import Foundation
import SwiftUI

class FavoritesViewModel: ObservableObject {
    @Published var cities: [CityModel] = sampleCities
    @Published var hobbies: [HobbyModel] = sampleHobbies
    @Published var books: [BookModel] = sampleBooks
    

    @Published var filteredCities: [CityModel] = sampleCities
    @Published var filteredHobbies: [HobbyModel] = sampleHobbies
    @Published var filteredBooks: [BookModel] = sampleBooks
    
    
    //Function used to find favorites via matching ids
    func toggle_favorite<T: Favoritable>(in items: inout [T], id: T.ID) {
        if let index = items.firstIndex(where: { $0.id == id }) {
            items[index].isFavorite.toggle()
        }
    }
        
    //filter function used to filter peoples searches
    func filter_all<T: Favoritable>(_ items: [T], searchText: String) -> [T] {
        if searchText.isEmpty {
            return items
        }

        return items.filter { item in
            item.searchableText.lowercased().contains(searchText.lowercased())
        }
    }

}

let sampleCities: [CityModel] = [

    CityModel(id : 1, cityName: "Cape Town", cityImage: "capetown", isFavorite: false),
    CityModel(id : 2, cityName: "Copenhagen", cityImage: "copenhagen", isFavorite: false),
    CityModel(id : 3, cityName: "Lisbon", cityImage: "lisbon", isFavorite: false),
    CityModel(id : 4, cityName: "Reykjavik", cityImage: "reykjavik", isFavorite: false),
    CityModel(id : 5, cityName: "Warsaw", cityImage: "warsaw", isFavorite: false),
    CityModel(id : 6, cityName: "London", cityImage: "london", isFavorite: false),
    CityModel(id : 7, cityName: "Monaco", cityImage: "monaco", isFavorite: false),
    CityModel(id : 8, cityName: "Amsterdam", cityImage: "amsterdam", isFavorite: false),
    CityModel(id : 9, cityName: "Los Angeles", cityImage: "losangeles", isFavorite: false)
]


let sampleHobbies: [HobbyModel] = [
    HobbyModel(id : 1, hobbyName: "Painting", hobbyIcon: "🎨", isFavorite: false),
    HobbyModel(id : 2, hobbyName: "Photography", hobbyIcon: "📷", isFavorite: false),
    HobbyModel(id : 3, hobbyName: "Guitar", hobbyIcon: "🎸", isFavorite: false),
    HobbyModel(id : 4, hobbyName: "Yoga", hobbyIcon: "🧘‍♀️", isFavorite: false),
    HobbyModel(id : 5, hobbyName: "Gardening", hobbyIcon: "🪴", isFavorite: false),
    HobbyModel(id : 6, hobbyName: "Cooking", hobbyIcon: "🍳", isFavorite: false),
    HobbyModel(id : 7, hobbyName: "Hiking", hobbyIcon: "🥾", isFavorite: false),
    HobbyModel(id : 8, hobbyName: "Writing", hobbyIcon: "✍️", isFavorite: false),
    HobbyModel(id : 9, hobbyName: "Dancing", hobbyIcon: "💃", isFavorite: false),
    HobbyModel(id : 10, hobbyName: "Knitting", hobbyIcon: "🧶", isFavorite: false),
    HobbyModel(id : 11, hobbyName: "Gaming", hobbyIcon: "🎮", isFavorite: false),
    HobbyModel(id : 12, hobbyName: "Calligraphy", hobbyIcon: "✒️", isFavorite: false),
]

let sampleBooks: [BookModel] = [
    BookModel(id : 1, bookTitle: "To Kill a Mockingbird", bookAuthor: "Harper Lee", isFavorite: false),
    BookModel(id : 2, bookTitle: "1984", bookAuthor: "George Orwell", isFavorite: false),
    BookModel(id : 3, bookTitle: "Pride and Prejudice", bookAuthor: "Jane Austen", isFavorite: false),
    BookModel(id : 4, bookTitle: "The Great Gatsby", bookAuthor: "F. Scott Fitzgerald", isFavorite: false),
    BookModel(id : 5, bookTitle: "The Catcher in the Rye", bookAuthor: "J.D. Salinger", isFavorite: false),
    BookModel(id : 6, bookTitle: "The Hobbit", bookAuthor: "J.R.R. Tolkien", isFavorite: false),
    BookModel(id : 7, bookTitle: "Fahrenheit 451", bookAuthor: "Ray Bradbury", isFavorite: false),
    BookModel(id : 8, bookTitle: "Jane Eyre", bookAuthor: "Charlotte Brontë", isFavorite: false),
    BookModel(id : 9, bookTitle: "The Alchemist", bookAuthor: "Paulo Coelho", isFavorite: false),
    BookModel(id : 10, bookTitle: "The Book Thief", bookAuthor: "Markus Zusak", isFavorite: false),
    BookModel(id : 11, bookTitle: "Moby-Dick", bookAuthor: "Herman Melville", isFavorite: false),
    BookModel(id : 12, bookTitle: "Crime and Punishment", bookAuthor: "Fyodor Dostoevsky", isFavorite: false)
]
