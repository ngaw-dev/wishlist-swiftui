//
//  MovieItemView.swift
//  tmdb-swiftui
//
//  Created by Amol Wankhede on 06/12/26.
//

import SwiftUI

struct MovieItemView: View {
    let movie: Movie
    
    var body: some View {
        Text(movie.title)
        AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w300\(movie.posterPath)")) { image in
            image.resizable().scaledToFit()
        } placeholder: {
            ProgressView()
        }
        .frame(width: 200, height: 200)

    }
}

#Preview {
    MovieItemView(movie: Movie.mockMovies[1])
}
