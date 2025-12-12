//
//  HomeView.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = Resolver.shared.resolve(HomeViewModel.self)
    @State private var selectedCategory = 0

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    SectionHeaderView(title: "Watch New Movies")
                    
                    CategoryView(
                        categories: viewModel.genre,
                        selected: $selectedCategory
                    )
                    .onChange(of: selectedCategory) { _, _ in
                        Task { await viewModel.loadMovies(form: 1, genre: "\(selectedCategory)") }
                    }
                    
                    MovieGridView(
                        movies: viewModel.isSearching
                        ? viewModel.filteredMovies
                        : viewModel.movies,
                        onItemAppear: { movie in
                            Task {
                                await viewModel.loadMoreMoviesIfNeeded(currentItem: movie)
                            }
                        }
                    )
                }
                .padding(.horizontal, 15)
            }
            .background(Color.black.ignoresSafeArea())
            .navigationBarHidden(true)
            .searchable(text: $viewModel.searchText, prompt: "Search TMDB")
            .onChange(of: viewModel.debouncedSearchText) { _, _ in
                Task { await viewModel.searchMovies() }
            }
            .refreshable {
                await viewModel.loadMovies(form: 1)
            }
        }
    }
}

#Preview {
    HomeView()
}
