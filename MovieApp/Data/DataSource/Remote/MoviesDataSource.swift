//
//  MovieDetailsDataSource.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

typealias MovieResponse = BaseResponseModel<PaginatedResponseModel<MovieModel>>

// MARK: - Protocol -

protocol CharactersDataSource {
    func getCharacters(from offset: Int, by searchKey: String?) async throws -> PaginatedResponseModel<CharacterModel>
}
// MARK: - Implementation -

class DefaultCharactersDataSource: CharactersDataSource {
    private let requestManger: RequestManager

    init(requestManger: RequestManager) {
        self.requestManger = requestManger
    }

    func getCharacters(from offset: Int, by searchKey: String?) async throws -> PaginatedResponseModel<CharacterModel> {
        let request = CharactersRequest.getCharacters(offset: offset, searchKey: searchKey)
        let response: CharactersResponse = try await requestManger.makeRequest(with: request)
        return response.data
    }
}
