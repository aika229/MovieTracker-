import Foundation

class PersistenceService {
    static let shared = PersistenceService()
    private let key = "saved_movies_list"

    private init() {}

    func loadMovies() -> [TrackedMovie] {
        guard let data = UserDefaults.standard.data(forKey: key) else { return [] }
        do {
            return try JSONDecoder().decode([TrackedMovie].self, from: data)
        } catch {
            print("Failed to load movies: \(error)")
            return []
        }
    }

    func save(movies: [TrackedMovie]) {
        do {
            let data = try JSONEncoder().encode(movies)
            UserDefaults.standard.set(data, forKey: key)
        } catch {
            print("Failed to save movies: \(error)")
        }
    }

    func addMovie(_ movie: TrackedMovie) {
        var current = loadMovies()
        current.append(movie)
        save(movies: current)
    }

 
    func updateMovie(_ movie: TrackedMovie) {
        var current = loadMovies()
        if let index = current.firstIndex(where: { $0.id == movie.id }) {
            current[index] = movie
            save(movies: current)
        }
    }


    func deleteMovie(_ movie: TrackedMovie) {
        var current = loadMovies()
        current.removeAll { $0.id == movie.id }
        save(movies: current)
    }
}
