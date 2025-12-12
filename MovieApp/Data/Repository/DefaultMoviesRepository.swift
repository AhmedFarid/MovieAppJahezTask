//
//  DefaultMoviesRepository.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

class DefaultMoviesRepository: MoviesRepository {

    private let moviesDataSource: MoviesDataSource

    init(moviesDataSource: MoviesDataSource) {
        self.moviesDataSource = moviesDataSource
    }

    func getMovies(from page: Int, cat genre: String?, by searchKey: String?) async -> Result<PaginatedResponse<Movie>, AppError> {
        do {
            let data = try await moviesDataSource.getMovies(from: page, cat: genre, by: searchKey)
            let movies = data.toDomain(dataType: Movie.self)
            return .success(movies)
        } catch {
            print(error.self)
            return .failure(error.toAppError)
        }
    }

    func getGenre() async -> Result<PaginatedResponse<Genre>, AppError> {
        do {
            let data = try await moviesDataSource.getGenre()
            let genre = data.toDomain(dataType: Genre.self)
            return .success(genre)
        } catch {
            print(error.self)
            return .failure(error.toAppError)
        }
    }

    func getMovieDetails(by id: Int) async -> Result<MovieDetails, AppError> {
        do {
            let data = try await moviesDataSource.getMovieDetails(by: id)
            let movieDetail = data.toDomain()
            return .success(movieDetail)
        } catch {
            print(error.self)
            return .failure(error.toAppError)
        }
    }

}
