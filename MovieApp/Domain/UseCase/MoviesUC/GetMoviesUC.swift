//
//  GetMoviesUC.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

struct GetMoviesParams {
    let page: Int
    let searchKey: String?
    let genre: String?
}

protocol GetMoviesUC {
    func execute(with params: GetMoviesParams) async -> Result<PaginatedResponse<Movie>, AppError>
    func getGenre() async -> Result<PaginatedResponse<Genre>, AppError>
    func getMovieDetails(by id: Int) async -> Result<MovieDetails, AppError>
}

class DefaultMoviesUC: GetMoviesUC {

    private var repository: MoviesRepository

    init(repository: MoviesRepository) {
        self.repository = repository
    }

    func execute(with params: GetMoviesParams) async -> Result<PaginatedResponse<Movie>, AppError> {
        return await repository.getMovies(from: params.page, cat: params.genre, by: params.searchKey)
    }

    func getGenre() async -> Result<PaginatedResponse<Genre>, AppError> {
        return await repository.getGenre()
    }

    func getMovieDetails(by id: Int) async -> Result<MovieDetails, AppError> {
        return await repository.getMovieDetails(by: id)
    }
}

