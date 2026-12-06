import Foundation

@Observable
final class SearchViewModel {
    var loadingState: LoadingState<[Movie]> = .idle
    var isLoading = false
    
    private var results: [Movie] = []
    private var currentSearchTerm = ""
    private var totalPages = 1
    
    private let service: SearchServiceProtocol
    
    init(service: SearchServiceProtocol) {
        self.service = service
    }
    
    func loadResults(searchTerm: String) async {
        guard currentSearchTerm != searchTerm else {
            return
        }
        loadingState = .loading
        
        do {
            let result = try await service.searchMovies(query: searchTerm)
            results = result.results
            currentSearchTerm = searchTerm
            totalPages = result.totalPages
            loadingState = results.isEmpty ? .empty : .loaded(results)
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
