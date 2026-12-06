// tmdb-swiftui/Views/FavouriteView.swift
import SwiftUI

struct FavouriteView: View {
    @State private var favourites = FavouriteViewModel()
    @Namespace private var zoomNamespace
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
            NavigationStack {
                List(favourites.favouriteMovies) { movie in
                    NavigationLink(value: movie) {
                        MovieRow(movie: movie, zoomNamespace: zoomNamespace)
                    }
                }
                .navigationDestination(for: Movie.self) { movie in
                    MovieItemView(movie: movie, zoomNamespace: zoomNamespace, favourites: favourites)
                }
            }
        }
    }
}

#Preview {
    var previewFavourites = FavouriteViewModel()
    previewFavourites.toggleFavourite(Movie.mockMovies[1])
    return FavouriteView()
}
