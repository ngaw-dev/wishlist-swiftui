import Foundation

@Observable
final class SearchViewModel {
    var loadingState = LoadingState<[Movie]> = .idle
    var isLoading = false
    
    private var results: [Movie] = []
    private var currentPage = 0
    private var totalPages = 1
    
    private let service: SearchServiceProtocol
    
    init(service: SearchServiceProtocol) {
        self.service = service
    }
    
    func loadResults(searchTerm: String) async {
        guard currentPage == 0 else {
            return
        }
        loadingState = .loading
        
        do {
            let result = try await service.searchMovies(query: searchTerm)
            results = result.results
            currentPage = result.page
            totalPages = result.totalPages
            loadingState = results.isEmpty ? .empty : .loaded(movies)
        } catch {
            handle(error)
        }
    }
    
    private func handle(_ error: Error) {
        let apiError = (error as? ApiError) ?? .unknownError(error: error)
        loadingState = .error(apiError)
        print("ERR: unable to load results \(apiError.serverMsg): VM")
    }
}
