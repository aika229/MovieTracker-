//
//  MovieSearchView.swift
//  MovieTrackerApp
//
import SwiftUI

struct MovieSearchView: View {
    @StateObject private var searchVM = MovieSearchViewModel()
    @EnvironmentObject var movieListVM: MovieListViewModel

    var body: some View {
        NavigationStack {
            VStack {
                TextField("Search movies...", text: $searchVM.query)
                    .textFieldStyle(.roundedBorder)
                    .padding()
                    .onSubmit {
                        Task { await searchVM.search() }
                    }

                if searchVM.isLoading {
                    ProgressView()
                        .padding()
                }

                if let error = searchVM.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .padding()
                }

                // ✅ Список фильмов
                List(searchVM.movies, id: \.id) { movie in  // <-- id: \.id
                    VStack(alignment: .leading, spacing: 8) {

                        Text(movie.title)
                            .font(.headline)

                        Text(movie.overview)
                            .font(.caption)
                            .lineLimit(3)

                        Button("Add to My Movies") {
                            let tracked = TrackedMovie(
                                id: UUID(),
                                tmdbID: movie.id,
                                title: movie.title,
                                overview: movie.overview,
                                posterPath: movie.posterPath ?? "",
                                releaseDate: movie.releaseDate ?? "",
                                status: .planned,
                                rating: 0
                            )
                            movieListVM.addMovie(tracked)
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding(.vertical, 6)
                }
            }
            .navigationTitle("Search")
        }
    }
}

#Preview {
    MovieSearchView()
        .environmentObject(MovieListViewModel())
}
