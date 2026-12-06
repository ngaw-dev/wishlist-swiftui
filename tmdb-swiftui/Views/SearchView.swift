// tmdb-swiftui/Views/SearchView.swift
import SwiftUI

struct SearchView: View {
    @State private var searchServiceViewModel = SearchViewModel(service: SearchService())
    @State private var search: String = ""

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

            Spacer()
        }
    }
}

#Preview {
    SearchView()
}
