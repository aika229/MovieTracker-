//
//  MovieSearchViewModel.swift
//  MovieTrackerApp
//
//  Created by MacBook on 08.02.2026.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class MovieSearchViewModel: ObservableObject {
    @Published var movies: [Movie] = []
    @Published var query: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    func search() async {
        guard !query.isEmpty else { return }
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let results = try await NetworkService.shared.searchMovies(query: query)
            movies = results
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
