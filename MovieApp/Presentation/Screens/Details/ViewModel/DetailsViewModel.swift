//
//  DetailsViewModel.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation
import Combine

@MainActor
final class DetailsViewModel: ObservableObject {

    // MARK: - Dependencies -
    private let getMoviesUseCase: any GetMoviesUC

    // MARK: - Observable Properties -
    @Published var movieDetail: MovieDetails?

    init(getMoviesUseCase: any GetMoviesUC) {
        self.getMoviesUseCase = getMoviesUseCase
    }
}

// MARK: - Action -
extension DetailsViewModel {
    func loadMovie(movieId: Int) async {
        let result = await getMoviesUseCase.getMovieDetails(by: movieId)

        switch result {
        case .success(let data):
            self.movieDetail = data
        case .failure(let error):
            print(error.localizedDescription)
        }
    }
}
