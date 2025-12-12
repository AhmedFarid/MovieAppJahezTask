//
//  MoviesDataSource.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

typealias MovieResponse = PaginatedResponseModel<MovieModel>
typealias GenreResponse = PaginatedResponseModel<GenreModel>
typealias MovieDetailsResponse = MovieDetailsModel

// MARK: - Protocol -

protocol MoviesDataSource {
    func getMovies(from page: Int, cat genre: String?, by searchKey: String?) async throws -> PaginatedResponseModel<MovieModel>
    func getGenre() async throws -> PaginatedResponseModel<GenreModel>
    func getMovieDetails(by id: Int) async throws -> MovieDetailsModel

}
// MARK: - Implementation -

class DefaultMoviesDataSource: MoviesDataSource {
    private let requestManger: RequestManager

    init(requestManger: RequestManager) {
        self.requestManger = requestManger
    }

    func getMovies(from page: Int, cat genre: String?, by searchKey: String?)  async throws -> PaginatedResponseModel<MovieModel> {
        let request = MoviesRequest.getMoviesRequest(page: page, genre: genre, searchKey: searchKey)
        let response: MovieResponse = try await requestManger.makeRequest(with: request)
        return response
    }

    func getGenre() async throws -> PaginatedResponseModel<GenreModel> {
        let request = GenreRequest.getGenreRequest
        let response: GenreResponse = try await requestManger.makeRequest(with: request)
        return response
    }

    func getMovieDetails(by id: Int) async throws -> MovieDetailsModel {
        let request = MoviesDetailsRequest.getMoviesDetails(id: id)
        let response: MovieDetailsResponse = try await requestManger.makeRequest(with: request)
        return response
    }
}
