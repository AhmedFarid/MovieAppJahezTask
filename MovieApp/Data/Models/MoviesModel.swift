//
//  MoviesModel.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

struct MovieModel: Codable {
    var adult: Bool?
    var backdropPath: String?
    var genreIDS: [Int]?
    var id: Int?
    var originalLanguage, originalTitle, overview: String?
    var popularity: Double?
    var posterPath, releaseDate, title: String?
    var video: Bool?
    var voteAverage: Double?
    var voteCount: Int?
}
