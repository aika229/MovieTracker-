//
//  MovieTrackerAppApp.swift
//  MovieTrackerApp
//
//  Created by MacBook on 08.02.2026.
//

import SwiftUI

@main
struct MovieTrackerAppApp: App {
    @StateObject var movieListVM = MovieListViewModel()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(movieListVM)
        }
    }
}
