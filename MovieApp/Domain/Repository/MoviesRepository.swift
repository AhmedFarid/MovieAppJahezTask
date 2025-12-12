//
//  MoviesRepository.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

protocol MoviesRepository {
    func getMovies(from page: Int, cat genre: String?, by searchKey: String?) async -> Result<PaginatedResponse<Movie>, AppError>
    func getGenre() async -> Result<PaginatedResponse<Genre>, AppError>
    func getMovieDetails(by id: Int) async -> Result<MovieDetails, AppError>
}
