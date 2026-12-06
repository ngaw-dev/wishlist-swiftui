// tmdb-swiftui/Views/FavouriteView.swift
import SwiftUI

struct FavouriteView: View {
    @State private var favourites = FavouriteViewModel()

    var body: some View {
        // system navigation bars always inset the title, so a plain
        // header is used to keep it flush with the top of the page
        HStack {
            Text("Favourites")
                .font(.largeTitle.bold())
                .frame(maxWidth: .infinity, alignment: .leading)
            Button("", systemImage: "arrow.up", action: { print("test") })
        }
        if favourites.favouriteMovies.isEmpty {
            Text("Nothing saved yet")
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else {
            // A Set has no stable order, so List can't consume it directly.
            // Sorting by id converts it to an ordered RandomAccessCollection.
            List(favourites.favouriteMovies.sorted { $0.id < $1.id }) { movie in
                FavouriteMovieRow(movie: movie)
            }
            .listStyle(.plain)
        }
    }
}

#Preview {
    var previewFavourites = FavouriteViewModel()
    previewFavourites.toggleFavourite(Movie.mockMovies[1])
    return FavouriteView()
}
