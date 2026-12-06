import Foundation

protocol SearchServiceProtocol {
    func searchMovies(query: String) async throws -> MoviesListResult
}

struct SearchService: SearchServiceProtocol {
    private var client: ApiClient
    
    init() {
        client = ApiClient()
    }
    
    func searchMovies(query: String) async throws -> MoviesListResult {
        try await client.execute(apiUrl: "/search/movie", queryItems: [URLQueryItem(name: "query", value: query)], as: MoviesListResult.self)
    }
}
