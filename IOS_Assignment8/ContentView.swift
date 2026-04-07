//
// ContentView.swift : Favorites
//
// Copyright © 2025 Auburn University.
// All Rights Reserved.



import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            ExploreTab()
                .tabItem {
                    Label("Explore", systemImage: "magnifyingglass")
                }

            FavoritesTab()
                .tabItem {
                    Label("Favorites", systemImage: "heart.fill")
                }
        }
    }
}
