import Foundation

protocol MovieServiceProtocol {
    func fetchMovies(page: Int) async throws -> MoviesListResult
}

struct MovieService: MovieServiceProtocol {
    private var client: ApiClient

    init() {
        client = ApiClient()
    }

    func fetchMovies(page: Int) async throws -> MoviesListResult {
        try await client.execute(apiUrl: "/trending/movie/day?page=\(page)", as: MoviesListResult.self)
    }
}

struct MockMovieService: MovieServiceProtocol {
    func fetchMovies(page _: Int) async throws -> MoviesListResult {
        // Single mock page so previews exercise the "no more pages" path.
        MoviesListResult(page: 1, totalPages: 1, results: Movie.mockMovies)
    }
}
