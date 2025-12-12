//
//  PaginatedResponseModel+DomainMapper.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

extension PaginatedResponseModel {
    typealias EntityType = PaginatedResponse

    func toDomain<DomainType>(dataType: DomainType.Type) -> PaginatedResponse<DomainType> {
        return PaginatedResponse<DomainType>(page: page,
                                             total_pages: total_pages,
                                             total_results: total_results,
                                             results: (results ?? []).compactMap({$0.toDomain() as? DomainType}),
                                             genres: (genres ?? []).compactMap({$0.toDomain() as? DomainType}))
    }
}
