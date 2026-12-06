import SwiftUI

struct MovieItemView: View {
    let movie: Movie
    var zoomNamespace: Namespace.ID
    let favourites: FavouriteViewModel

    // IMDb brand yellow for accents
    private let imdbYellow = Color(red: 0.96, green: 0.77, blue: 0.09)

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                hero
                storyline
            }
        }
        .ignoresSafeArea(edges: .top)
        .background(Color(uiColor: .systemBackground))
        .toolbar {
            // toolbar instead of a custom overlay so it sits in the nav bar
            Button {
                favourites.toggleFavourite(movie)
            } label: {
                Image(systemName: favourites.isFavourite(movie) ? "heart.fill" : "heart")
                    .foregroundStyle(favourites.isFavourite(movie) ? imdbYellow : .white)
                    .symbolEffect(.bounce, value: favourites.isFavourite(movie))
            }
        }
    }

    /// Full-bleed poster with title + release date overlaid on a scrim, like IMDb's hero
    private var hero: some View {
        AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w780\(movie.posterPath)")) { image in
            image.resizable().scaledToFill()
        } placeholder: {
            Rectangle()
                .fill(Color(uiColor: .systemGray5))
                .overlay { ProgressView() }
        }
        .frame(height: 440)
        .frame(maxWidth: .infinity)
        .clipped()
        .overlay(alignment: .bottom) {
            // Scrim keeps the overlaid title readable on light posters
            LinearGradient(colors: [.clear, .black.opacity(0.9)], startPoint: .center, endPoint: .bottom)
                .allowsHitTesting(false)
        }
        .overlay(alignment: .bottomLeading) {
            VStack(alignment: .leading, spacing: 6) {
                Text(movie.title)
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                Text(DateFormat.displayDate(movie.releaseDate))
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(imdbYellow)
            }
            .padding()
        }
        .navigationTransition(.zoom(sourceID: movie.title, in: zoomNamespace))
    }

    /// IMDb-style "Storyline" section
    private var storyline: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Storyline")
                .font(.title3.weight(.bold))
            Text(movie.overview)
                .font(.body)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    var fav = FavouriteViewModel()
    fav.toggleFavourite(Movie.mockMovies[1])
    return MovieItemView(movie: Movie.mockMovies[0], zoomNamespace: Namespace().wrappedValue, favourites: fav)
}
