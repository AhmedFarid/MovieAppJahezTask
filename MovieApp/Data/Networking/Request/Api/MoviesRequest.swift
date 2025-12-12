//
//  MoviesRequest.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

enum MoviesRequest: RequestProtocol {
    case getMoviesRequest(page: Int, genre: String?, searchKey: String?)
    var path: String {
        "/3/discover/movie"
    }

    var urlParams: [String : String?] {
        switch self {
        case .getMoviesRequest(page: let page, genre: let genre, searchKey: let searchKey):
            var params = [
                "include_adult": "false",
                "page": "\(page)",
                "sort_by": "popularity.desc",
                "with_genres": genre

            ]
            if let searchKey {
                params["with_keywords"] = searchKey
            }
            return params
        }
    }
    var requestType: RequestType {
        .GET
    }
}


enum GenreRequest: RequestProtocol {
    case getGenreRequest
    var path: String {
        "/3/genre/movie/list"
    }

    var requestType: RequestType {
        .GET
    }
}

enum MoviesDetailsRequest: RequestProtocol {
    case getMoviesDetails(id: Int)
    var path: String {
        switch self {
        case.getMoviesDetails(id: let id):
            return "/3/movie/\(id)"
        }
    }

    var requestType: RequestType {
        .GET
    }
}
