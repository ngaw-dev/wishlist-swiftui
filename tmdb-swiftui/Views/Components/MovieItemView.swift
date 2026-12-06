//
//  MovieItemView.swift
//  tmdb-swiftui
//
//  Created by Amol Wankhede on 06/12/26.
//

import SwiftUI

struct MovieItemView: View {
    let movie: Movie
    var zoomNamespace: Namespace.ID

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Text(movie.title)
                    .font(.headline)
                AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w300\(movie.posterPath)")) { image in
                    image.resizable().scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 200, height: 200)
                .navigationTransition(.zoom(sourceID: movie.title, in: zoomNamespace))
                Text(movie.overview)
                    .font(.body)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
    }
}

#Preview {
    MovieItemView(movie: Movie.mockMovies[1], zoomNamespace: Namespace().wrappedValue)
}
