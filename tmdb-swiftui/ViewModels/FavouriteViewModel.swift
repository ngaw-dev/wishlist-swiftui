import Foundation

@Observable
final class FavouriteViewModel {
    private(set) var favouriteIds: Set<Int> = []
    private let storageKey = "favouriteMovies"
    private(set) var error: Bool = false
    
    init() {
        load()
    }
    
    func isFavourite(_ movie: Movie) -> Bool {
        favouriteIds.contains(movie.id)
    }
    
    func toggleFavourite(_ movie: Movie) {
        if isFavourite(movie) {
            favouriteIds.remove(movie.id)
        } else {
            favouriteIds.insert(movie.id)
        }
        
        persist()
    }
    
    private func load() {
        favouriteIds = Set(UserDefaults.standard.array(forKey: storageKey) as? [Int] ?? [])
        print("DEBUG: \(favouriteIds)")
    }

    private func persist() {
        UserDefaults.standard.set(Array(favouriteIds), forKey: storageKey)
    }
}
