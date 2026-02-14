import Foundation

    enum NetworkError: Error, LocalizedError {
        case invalidURL
        case serverError
        case decodingError
        case unknown(Error)
        
        var errorDescription: String? {
            switch self {
            case .invalidURL: return "The URL was invalid."
            case .serverError: return "There was an issue with the server."
            case .decodingError: return "Failed to decode the data."
            case .unknown(let error): return error.localizedDescription
            }
        }
    }

    class NetworkService {
        static let shared = NetworkService()
        private init() {}
        
        private let apiKey = "8d2880af9ff6318e8c0969206d78d2af"
        
        func searchMovies(query: String) async throws -> [Movie] {
            guard let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
                  let url = URL(string: "https://api.themoviedb.org/3/search/movie?api_key=\(apiKey)&query=\(encodedQuery)") else {
                throw NetworkError.invalidURL
            }
            
            let (data, response) = try await URLSession.shared.data(from: url)
            
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                throw NetworkError.serverError
            }
            
            do {
                let decoded = try JSONDecoder().decode(MovieResponse.self, from: data)
                return decoded.results
            } catch {
                throw NetworkError.decodingError
            }
        }
    }
