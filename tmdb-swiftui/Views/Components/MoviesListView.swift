import SwiftUI

struct MoviesListView: View {
    let movies: [Movie]
    var loadMore: ((Movie) -> Void)?

    var body: some View {
        List(movies) { movie in
            VStack(alignment: .leading) {
                Text(movie.title)
                    .font(.headline)
                Text(movie.releaseDate)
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
}

#Preview {
    MoviesListView(movies: Movie.mockMovies)
}
