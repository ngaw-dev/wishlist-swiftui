import SwiftUI

struct MoviesListView: View {
    let movies: [Movie]
    var loadMore: ((Movie) -> Void)?

    var body: some View {
        NavigationStack {
            List(movies) { movie in
                NavigationLink(value: movie) {
                    VStack(alignment: .leading) {
                        Text(movie.title)
                            .font(.headline)
                        Text(DateFormat.displayDate(movie.releaseDate))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        //                Text("overview")
                        //                Text("poster")
                        //                Text("genreIds")
                        //                Text("releaseDate")
                    }
                    // Prefetch trigger: fires as the last row appears, before the
                    // user hits the bottom of the list.
                    .onAppear {
                        loadMore?(movie)
                    }
                }
            }
            .navigationTitle("Movies")
            .navigationDestination(for: Movie.self) {
                movie in
                    VStack {
                        Text(movie.title)
                        Text(movie.posterPath)
                    }
                }
        }
    }
}

#Preview {
    MoviesListView(movies: Movie.mockMovies)
}
