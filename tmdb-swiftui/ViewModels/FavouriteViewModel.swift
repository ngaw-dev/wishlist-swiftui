import Foundation

@Observable
final class FavouriteViewModel {
    private(set) var favouriteMovies: Set<Movie> = []
    private let storageKey = "favourites"
    private(set) var error: Bool = false

    init() {
        load()
    }

    func isFavourite(_ movie: Movie) -> Bool {
        favouriteMovies.contains(movie)
    }

    func toggleFavourite(_ movie: Movie) {
        if isFavourite(movie) {
            favouriteMovies.remove(movie)
        } else {
            favouriteMovies.insert(movie)
        }

        persist()
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else {
            return // Nothing saved yet; keep the empty set.
        }
        do {
            favouriteMovies = try JSONDecoder().decode(Set<Movie>.self, from: data)
        } catch {
            self.error = true
            print("error in loading \(error)")
        }
        print("DEBUG: \(favouriteMovies)")
    }

    private func persist() {
        do {
            let data = try JSONEncoder().encode(favouriteMovies)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            self.error = true
            print("error in encoding \(error)")
        }
        print("DEBUG: \(favouriteMovies)")
    }
}
