//
//  PaginatedResponseModel.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

struct PaginatedResponseModel<T: Codable & DomainMapper>: Codable {
    let page, total_pages, total_results: Int?
    let results: [T]?
    let genres: [T]?
}
