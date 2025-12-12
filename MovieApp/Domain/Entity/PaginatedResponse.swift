//
//  PaginatedResponse.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

struct PaginatedResponse<T: Equatable>: Equatable {
    let page, total_pages, total_results: Int?
    let results: [T]?
    let genres: [T]?

    static func == (lhs: PaginatedResponse<T>, rhs: PaginatedResponse<T>) -> Bool {
            lhs.page == rhs.page &&
            lhs.total_pages == rhs.total_pages &&
            lhs.total_results == rhs.total_results &&
            lhs.results == rhs.results &&
            lhs.genres == rhs.genres

    }
}

