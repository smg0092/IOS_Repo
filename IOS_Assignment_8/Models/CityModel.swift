//
//  CityModel.swift
//  Favorites
//
struct CityModel: Identifiable, Favoritable {
    let id: Int
    let cityName: String
    let cityImage: String
    var isFavorite: Bool

    var searchableText: String {
        return cityName
    }
}
