//
//  MainTabView.swift
//  MovieTrackerApp
//
//  Created by MacBook on 08.02.2026.
//
import SwiftUI

struct MainTabView: View {
    @StateObject var movieListVM = MovieListViewModel() // общий источник правды

    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .environmentObject(movieListVM)

            MovieSearchView()
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }
                .environmentObject(movieListVM)

            MovieListView()
                .tabItem {
                    Label("My Movies", systemImage: "film.fill")
                }
                .environmentObject(movieListVM)
        }
    }
}

#Preview {
    MainTabView()
}
