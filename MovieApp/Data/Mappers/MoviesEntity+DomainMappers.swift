//
//  MoviesEntity+DomainMappers.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

extension MovieModel: DomainMapper {
    typealias EntityType = Movie

    func toDomain() -> Movie {
        return Movie(
            id: id ?? 0,
            name: title,
            description: overview,
            image: URL(string: "\(APIConstants.baseImageUrl)\(posterPath ?? "")"),
            year: releaseDate
        )
    }
}
