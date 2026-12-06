// tmdb-swiftui/ViewModels/FavouriteViewModel.swift
import Foundation

@Observable
final class FavouriteViewModel {
    private(set) var favouriteMovies: [Movie] = []
    private let storageKey = "favourites-movies"
    private(set) var error: Bool = false

    init() {
        load()
    }

    func isFavourite(_ movie: Movie) -> Bool {
        favouriteMovies.contains { $0.id == movie.id }
    }

    func toggleFavourite(_ movie: Movie) {
        if isFavourite(movie) {
            favouriteMovies.removeAll { $0.id == movie.id }
        } else {
            favouriteMovies.append(movie)
        }

        persist()
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else {
            return // Nothing saved yet; keep it empty.
        }
        do {
            favouriteMovies = try JSONDecoder().decode([Movie].self, from: data)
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
