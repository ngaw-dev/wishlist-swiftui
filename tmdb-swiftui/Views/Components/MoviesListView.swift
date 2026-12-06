import SwiftUI

struct MoviesListView: View {
    let movies: [Movie]
    var loadMore: ((Movie) -> Void)?
    let favourites:  FavouriteViewModel
    
    @Namespace private var zoomNamespace

    var body: some View {
        NavigationStack {
            List(movies) { movie in
                NavigationLink(value: movie) {
                    VStack(alignment: .leading) {
                        Text(movie.title)
                            .font(.headline)
                            .matchedTransitionSource(id: movie, in: zoomNamespace)
                        Text(DateFormat.displayDate(movie.releaseDate))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    // Prefetch trigger: fires as the last row appears, before the
                    // user hits the bottom of the list.
                    .onAppear {
                        loadMore?(movie)
                    }
                }
            }
            .navigationTitle("Movies")
            .navigationDestination(for: Movie.self) { movie in
                MovieItemView(movie: movie, zoomNamespace: zoomNamespace, favourites: favourites)
            }
        }
    }
}

#Preview {
    var fav = FavouriteViewModel()
    fav.toggleFavourite(Movie.mockMovies[1])
    return MoviesListView(movies: Movie.mockMovies, favourites: fav)
}

