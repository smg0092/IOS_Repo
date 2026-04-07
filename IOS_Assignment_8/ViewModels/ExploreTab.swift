//
// ExploreTab.swift : Favorites
//


import SwiftUI

struct ExploreTab: View {
    @EnvironmentObject var viewModel: FavoritesViewModel
    
    @State private var selectedCategory = 0
    @State private var searchText = ""

    var body: some View {
        VStack {
            Picker("Category", selection: $selectedCategory) {
                Text("Cities").tag(0)
                Text("Hobbies").tag(1)
                Text("Books").tag(2)
            }
            .pickerStyle(.segmented)
            .padding()

            List {
                if selectedCategory == 0 {
                    ForEach(viewModel.filteredCities) { city in
                        CityRow(city: city)
                    }
                } else if selectedCategory == 1 {
                    ForEach(viewModel.filteredHobbies) { hobby in
                        HobbyRow(hobby: hobby)
                    }
                } else {
                    ForEach(viewModel.filteredBooks) { book in
                        BookRow(book: book)
                    }
                }
            }
        }
        .searchable(text: $searchText)
        .onChange(of: searchText) { _ in update_filtered_lists() }
    }

    func update_filtered_lists() {
        switch selectedCategory {
        case 0:
            viewModel.filteredCities = viewModel.filter_all(viewModel.cities, searchText: searchText)
        case 1:
            viewModel.filteredHobbies = viewModel.filter_all(viewModel.hobbies, searchText: searchText)
        case 2:
            viewModel.filteredBooks = viewModel.filter_all(viewModel.books, searchText: searchText)
        default:
            break
        }
    }
}

struct CityRow: View {
    let city: CityModel
    @EnvironmentObject var viewModel: FavoritesViewModel

    var body: some View {
        HStack {
            Text(city.cityName)
            Spacer()
            Image(systemName: city.isFavorite ? "heart.fill" : "heart")
                .foregroundColor(.red)
                .onTapGesture {
                    var updated = viewModel.cities
                    viewModel.toggle_favorite(in: &updated, id: city.id)
                    viewModel.cities = updated
                    viewModel.filteredCities = viewModel.filter_all(updated, searchText: "")
                }
        }
    }
}

struct HobbyRow: View {
    let hobby: HobbyModel
    @EnvironmentObject var viewModel: FavoritesViewModel

    var body: some View {
        HStack {
            Text(hobby.hobbyName)
            Spacer()
            Image(systemName: hobby.isFavorite ? "heart.fill" : "heart")
                .foregroundColor(.red)
                .onTapGesture {
                    var updated = viewModel.hobbies
                    viewModel.toggle_favorite(in: &updated, id: hobby.id)
                    viewModel.hobbies = updated
                    viewModel.filteredHobbies = viewModel.filter_all(updated, searchText: "")
                }
        }
    }
}

struct BookRow: View {
    let book: BookModel
    @EnvironmentObject var viewModel: FavoritesViewModel

    var body: some View {
        HStack {
            Text(book.bookTitle)
            Spacer()
            Image(systemName: book.isFavorite ? "heart.fill" : "heart")
                .foregroundColor(.red)
                .onTapGesture {
                    var updated = viewModel.books
                    viewModel.toggle_favorite(in: &updated, id: book.id)
                    viewModel.books = updated
                    viewModel.filteredBooks = viewModel.filter_all(updated, searchText: "")
                }
        }
    }
}
