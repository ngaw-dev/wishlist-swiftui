// tmdb-swiftui/Views/Components/FavouriteMovieRow.swift
import SwiftUI

/// IMDb-style row: poster on the left, title/date/overview on the right
struct FavouriteMovieRow: View {
    let movie: Movie

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            poster
            VStack(alignment: .leading, spacing: 4) {
                Text(movie.title)
                    .font(.headline)
                Text(DateFormat.displayDate(movie.releaseDate))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(movie.overview)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(3) // keeps rows a uniform height like IMDb
            }
        }
    }

    private var poster: some View {
        AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w185\(movie.posterPath)")) { image in
            image.resizable().scaledToFill()
        } placeholder: {
            Rectangle()
                .fill(Color(uiColor: .systemGray5))
        }
        .frame(width: 80, height: 120) // 2:3 poster ratio
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

#Preview {
    List(Movie.mockMovies) { movie in
        FavouriteMovieRow(movie: movie)
    }
    .listStyle(.plain)
}
