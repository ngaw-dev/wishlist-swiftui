import Foundation

@Observable
final class MoviesViewModel {
    var loadingState: LoadingState<[Movie]> = .idle
    var isLoadingMore = false

    private var movies: [Movie] = []
    private var currentPage = 0
    private var totalPages = 1

    private let service: MovieServiceProtocol

    init(service: MovieServiceProtocol) {
        self.service = service
    }

    func loadMovies() async {
        guard currentPage == 0 else { return } // already loaded; refresh resets below
        loadingState = .loading

        do {
            let result = try await service.fetchMovies(page: 1)
            movies = result.results
            currentPage = result.page
            totalPages = result.totalPages
            loadingState = movies.isEmpty ? .empty : .loaded(movies)
        } catch {
            handle(error)
        }
    }

    /// Infinite scroll: called when the last row appears. Skips work while a
    /// page is already in flight, when we're on the last page, or when the
    /// initial load failed (retry owns that path).
    func loadMoreMoviesIfNeeded(currentItem movie: Movie) async {
        guard currentPage < totalPages, !isLoadingMore, case .loaded = loadingState,
              movies.last?.id == movie.id else { return }

        isLoadingMore = true
        defer { isLoadingMore = false }

        do {
            let result = try await service.fetchMovies(page: currentPage + 1)
            // TMDB trending can repeat a movie across pages; keep IDs unique
            // or ForEach renders duplicates with undefined behavior.
            let knownIds = Set(movies.map(\.id))
            movies.append(contentsOf: result.results.filter { !knownIds.contains($0.id) })
            currentPage = result.page
            totalPages = result.totalPages
            loadingState = .loaded(movies)
        } catch {
            handle(error)
        }
    }

    private func handle(_ error: Error) {
        let apiError = (error as? ApiError) ?? .unknownError(error: error)
        loadingState = .error(apiError)
        print("ERR: unable to load movies \(apiError.serverMsg): VM")
    }
}
