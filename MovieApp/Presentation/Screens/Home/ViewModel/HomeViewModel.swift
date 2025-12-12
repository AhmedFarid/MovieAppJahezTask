//
//  HomeViewModel.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation
import Combine

@MainActor
final class HomeViewModel: ObservableObject {

    // MARK: - Dependencies -
    private let getMoviesUseCase: any GetMoviesUC

    // MARK: - Properties -
    private var currentPage = 1
    private var totalCount = 0
    private let debounceTime: Int

    // MARK: - Observable Properties -
    @Published var movies: [Movie] = []
    @Published var filteredMovies: [Movie] = []
    @Published var genre: [Genre] = []
    @Published var searchText = ""
    @Published var debouncedSearchText = ""

    var selectedGenre = ""
    var isSearching: Bool {
        return !debouncedSearchText.isEmpty
    }

    init(getMoviesUseCase: any GetMoviesUC, debounceTime: Int = 700) {
        self.getMoviesUseCase = getMoviesUseCase
        self.debounceTime = debounceTime
        setupSearchDenouncer()

        Task {
            await loadMovies()
            await getGenre()
        }
    }

    private func setupSearchDenouncer() {
        $searchText
            .debounce(for: .milliseconds(debounceTime), scheduler: RunLoop.main)
            .assign(to: &$debouncedSearchText)
    }
}

// MARK: - Action -
extension HomeViewModel {
    func loadMovies(form page: Int = 1, genre: String = "") async {
        self.selectedGenre = genre
        let result = await getMoviesUseCase.execute(
            with: GetMoviesParams(page: page, searchKey: debouncedSearchText.isEmpty
                                  ? nil: debouncedSearchText, genre: genre))

        switch result {
        case .success(let data):
            if page == 1 {
                movies = data.results ?? []
            } else {
                movies.append(contentsOf: data.results ?? [])
            }
            totalCount = data.total_results ?? 0
        case .failure(let error):
            print(error)
        }
    }

    func searchMovies() async {
        if debouncedSearchText.isEmpty {
               filteredMovies = movies
           } else {
               let key = debouncedSearchText.lowercased()
               filteredMovies = movies.filter {
                   ($0.name?.lowercased().contains(key)) ?? false
               }
           }
        print(filteredMovies)
       // await loadMovies()
    }

    func loadMoreMoviesIfNeeded(currentItem: Movie) async {
        guard movies.last?.id == currentItem.id else { return }
        currentPage += 1
        await loadMovies(form: currentPage, genre: selectedGenre)
    }

    func getGenre() async {
        let result = await getMoviesUseCase.getGenre()
        switch result {
        case .success(let data):
            self.genre = data.genres ?? []
            print(genre)
        case .failure(let error):
            print(error)
        }
    }
}
