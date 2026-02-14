//
//  MovieListViewModel.swift
//  MovieTrackerApp
//
//  Created by MacBook on 08.02.2026.
//

import Foundation
import SwiftUI
import Combine 

class MovieListViewModel: ObservableObject {
    @Published var movies: [TrackedMovie] = []

    init() {
        // Загружаем фильмы из UserDefaults через PersistenceService
        movies = PersistenceService.shared.loadMovies()
    }

    // Добавить фильм
    func addMovie(_ movie: TrackedMovie) {
        if !movies.contains(where: { $0.id == movie.id }) {
            movies.append(movie)
            PersistenceService.shared.addMovie(movie)
        }
    }

    // Обновить фильм
    func updateMovie(_ movie: TrackedMovie) {
        if let index = movies.firstIndex(where: { $0.id == movie.id }) {
            movies[index] = movie
            PersistenceService.shared.updateMovie(movie)
        }
    }

    // Удалить фильм
    func deleteMovie(_ movie: TrackedMovie) {
        movies.removeAll { $0.id == movie.id }
        PersistenceService.shared.deleteMovie(movie)
    }
}
