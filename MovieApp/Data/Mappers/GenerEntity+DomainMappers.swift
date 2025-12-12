//
//  GenerEntity+DomainMappers.swift
//  MovieApp
//
//  Created by Farido on 10/12/2025.
//

import Foundation

extension GenreModel: DomainMapper {
    typealias EntityType = Genre

    func toDomain() -> Genre {
        return Genre(id: id, name: name)
    }
}
