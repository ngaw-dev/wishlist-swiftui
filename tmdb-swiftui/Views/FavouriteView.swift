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
            // IDs only for now: no stored Movie data, so resolve later via fetch-by-id
            List(favourites.favouriteMovies) { movie in
                Text("\(movie.title)")
            }
        }
    }
}

#Preview {
    var previewFavourites = FavouriteViewModel()
    previewFavourites.toggleFavourite(Movie.mockMovies[1])
    return FavouriteView()
}
