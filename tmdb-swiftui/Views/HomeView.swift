import SwiftUI

struct HomeView: View {
    @State private var moviesViewModel = MoviesViewModel(service: MovieService())
    @State private var favouritesViewModel = FavouriteViewModel()

    var body: some View {
        Group {
            switch moviesViewModel.loadingState {
            case .idle, .loading:
                ProgressView()
            case .empty:
                Text("Nothing to show")
            case let .error(error):
                ErrorView(error: error, retry: moviesViewModel.loadMovies)
            case let .loaded(list):
                MoviesListView(movies: list, loadMore: { movie in
                    Task {
                        await moviesViewModel.loadMoreMoviesIfNeeded(currentItem: movie)
                    }
                }, favourites: favouritesViewModel)
            }
        }
        .task {
            await moviesViewModel.loadMovies()
        }
    }
}

#Preview {
    HomeView()
}
