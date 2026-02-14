import SwiftUI

struct MovieDetailView: View {
    @EnvironmentObject var movieListVM: MovieListViewModel
    @State var movie: TrackedMovie  // локальное состояние для редактирования

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                // Постер
                if let posterPath = movie.posterPath, !posterPath.isEmpty,
                   let url = URL(string: "https://image.tmdb.org/t/p/w500\(posterPath)") {
                    AsyncImage(url: url) { image in
                        image
                            .resizable()
                            .scaledToFit()
                    } placeholder: {
                        Color.gray.opacity(0.3)
                    }
                    .frame(height: 300)
                    .cornerRadius(8)
                }

                // Название фильма
                Text(movie.title)
                    .font(.title)
                    .bold()

                // Описание
                Text(movie.overview)
                    .font(.body)

                // Toggle для статуса "Watched"
                Toggle("Watched", isOn: Binding(
                    get: { movie.status == .watched },
                    set: { newValue in
                        movie.status = newValue ? .watched : .planned
                        movieListVM.updateMovie(movie) // сохраняем изменения
                    }
                ))

                // Stepper для рейтинга
                Stepper("Rating: \(movie.rating)/5", value: $movie.rating, in: 0...5)
                    .onChange(of: movie.rating) { _ in
                        movieListVM.updateMovie(movie)
                    }

                // Кнопка удаления
                Button(role: .destructive) {
                    movieListVM.deleteMovie(movie)
                } label: {
                    Text("Delete Movie")
                        .frame(maxWidth: .infinity)
                }
                .padding(.top)
            }
            .padding()
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
#Preview {
    MovieDetailView(movie: TrackedMovie(
        id: UUID(),
        tmdbID: 123,
        title: "Example Movie",
        overview: "This is a brief overview of the example movie used for previews.",
        posterPath: nil,
        releaseDate: "2026-02-08",
        status: .planned,
        rating: 3
    ))
    .environmentObject(MovieListViewModel())
    .previewDisplayName("Movie Details")
}
