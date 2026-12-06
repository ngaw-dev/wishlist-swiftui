import Foundation

struct Movie: Codable, Identifiable, Hashable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String
    let releaseDate: String
}

struct MoviesListResult: Codable {
    let page: Int
    let totalPages: Int
    let results: [Movie]
}

extension Movie {
    static let mockMovies: [Movie] = [
        Movie(
            id: 1,
            title: "Inception",
            overview: "A thief who steals corporate secrets through dream-sharing technology.",
            posterPath: "/ljsZTbVsrQSqZgWeep2B1QiDKuh.jpg",
            releaseDate: "2010-07-16"
        ),
        Movie(
            id: 2,
            title: "The Dark Knight",
            overview: "Batman faces the Joker, a criminal mastermind who plunges Gotham into chaos.",
            posterPath: "/qJ2tW6WMUDux911r6m7haRef0WH.jpg",
            releaseDate: "2008-07-18"
        ),
        Movie(
            id: 3,
            title: "Interstellar",
            overview: "A team of explorers travel through a wormhole in space in an attempt to save humanity.",
            posterPath: "/yQvGrMoipbRoddT0ZR8tPoR7NfX.jpg",
            releaseDate: "2014-11-07"
        ),
    ]
}
