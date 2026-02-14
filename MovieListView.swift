import SwiftUI

struct MovieListView: View {
    @EnvironmentObject var movieListVM: MovieListViewModel
    @State private var showingForm = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(movieListVM.movies) { movie in
                    NavigationLink(destination: MovieDetailView(movie: movie)) {
                        HStack {
                            if let url = URL(string: "https://image.tmdb.org/t/p/w200\(movie.posterPath ?? "")") {
                                AsyncImage(url: url) { img in
                                    img.resizable().scaledToFit()
                                } placeholder: {
                                    Color.gray
                                }
                                .frame(width: 50, height: 75)
                                .cornerRadius(4)
                            }

                            VStack(alignment: .leading) {
                                Text(movie.title)
                                    .font(.headline)
                                Text(movie.statusText)
                                    .font(.caption)
                            }

                            Spacer()
                            Text("\(movie.rating)/5")
                        }
                    }
                }
                .onDelete { indexSet in
                    indexSet.forEach { index in
                        let movie = movieListVM.movies[index]
                        movieListVM.deleteMovie(movie)
                    }
                }
            }
            .listStyle(.plain)
            .navigationTitle("My Movies")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingForm = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingForm) {
                MovieFormView()
                    .environmentObject(movieListVM)
            }
        }
    }
}

extension TrackedMovie {
    var statusText: String {
        switch status {
        case .planned: return "Planned"
        case .watching: return "Watching"
        case .watched: return "Watched"
        }
    }
}
