import Foundation

@Observable
final class FavouriteViewModel {
    private(set) var isFavourite: [Movie] = []
    private let storageKey = "favouriteMovies"
    private(set) var error: Bool = false
    
    init() {
        load()
    }
    
    private func load() {
        
    }

    private func persist() {
        
    }
}
