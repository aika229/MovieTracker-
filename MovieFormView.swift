import SwiftUI

struct MovieFormView: View {
    @EnvironmentObject var movieListVM: MovieListViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var title: String = ""
    @State private var overview: String = ""
    @State private var posterPath: String = ""
    @State private var releaseDate: String = ""
    @State private var tmdbID: String = ""  // введём как String, потом преобразуем в Int
    @State private var rating: Int = 0
    @State private var status: WatchStatus = .planned

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Movie Info")) {
                    TextField("Title", text: $title)
                    TextField("Overview", text: $overview)
                    TextField("Poster Path", text: $posterPath)
                    TextField("Release Date", text: $releaseDate)
                    TextField("TMDB ID (number)", text: $tmdbID)
                        .keyboardType(.numberPad)
                    Stepper("Rating: \(rating)/5", value: $rating, in: 0...5)
                    Picker("Status", selection: $status) {
                        Text("Planned").tag(WatchStatus.planned)
                        Text("Watched").tag(WatchStatus.watched)
                        Text("Watching").tag(WatchStatus.watching)
                    }
                    .pickerStyle(.segmented)
                }

                Button("Save Movie") {
                    // преобразуем tmdbID в Int, если не удалось, присвоим 0
                    let tmdbInt = Int(tmdbID) ?? 0

                    let newMovie = TrackedMovie(
                        id: UUID(),
                        tmdbID: tmdbInt,
                        title: title,
                        overview: overview,
                        posterPath: posterPath,
                        releaseDate: releaseDate,
                        status: status,
                        rating: rating
                    )

                    movieListVM.addMovie(newMovie)
                    dismiss()
                }
            }
            .navigationTitle("Add Movie")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
