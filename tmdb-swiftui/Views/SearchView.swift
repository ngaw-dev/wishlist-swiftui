// tmdb-swiftui/Views/SearchView.swift
import SwiftUI

struct SearchView: View {
    @State private var searchServiceViewModel = SearchViewModel(service: SearchService())
    @State private var search: String = ""
    @Namespace private var zoomNamespace
    let favourites = FavouriteViewModel()

    var body: some View {
        VStack(spacing: 0) {
            // Search field pinned to the top of the screen.
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                TextField("Search movies", text: $search)
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                    .onSubmit {
                        Task {
                            await searchServiceViewModel.loadResults(searchTerm: search)
                        }
                    }
                if !search.isEmpty {
                    Button {
                        search = ""
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .padding(10)
            .background(.bar, in: .rect(cornerRadius: 10))
            switch searchServiceViewModel.loadingState {
            case .idle, .loading:
                Spacer()
                ProgressView()
                Spacer()
            case .empty:
                Spacer()
                Text("No results for “\(search)”")
                    .foregroundStyle(.secondary)
                Spacer()
            case let .error(error):
                Spacer()
                ErrorView(error: error, retry: loadResults)
                Spacer()
            case let .loaded(results):
                NavigationStack {
                    List(results) { movie in
                        NavigationLink(value: movie) {
                            MovieRow(movie: movie, zoomNamespace: zoomNamespace)
                        }
                    }
                    .listStyle(.plain)
                    .navigationDestination(for: Movie.self) {
                            movie in {
                            MovieItemView(movie: movie, zoomNamespace: zoomNamespace, favourites: favourites)
                    }
                }
            }
        }
    }

    private func loadResults() async {
        await searchServiceViewModel.loadResults(searchTerm: search)
    }
}

#Preview {
    SearchView()
}
