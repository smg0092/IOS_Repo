//
// FavoritesTab.swift : Favorites
//



import SwiftUI

struct FavoritesTab: View {
    @EnvironmentObject var viewModel: FavoritesViewModel

    var body: some View {
        List {
            ForEach(viewModel.cities.filter { $0.isFavorite }) {
                city in Text(city.cityName)
            }

            
            ForEach(viewModel.hobbies.filter { $0.isFavorite }) {
                hobby in Text(hobby.hobbyName)
            }
            
            ForEach(viewModel.books.filter { $0.isFavorite }) {
                book in Text(book.bookTitle)
            }
        }
        .navigationTitle("Favorites")
    }
}

#Preview {
    FavoritesTab()
        .environmentObject(FavoritesViewModel())
}
