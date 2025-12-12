//
//  MovieDetailes.swift
//  MovieApp
//
//  Created by Farido on 10/12/2025.
//

import Foundation

struct MovieDetailsModel: Codable {
    var adult: Bool?
    var backdropPath: String?
    var budget: Int?
    var homepage: String?
    var id: Int?
    var imdbID, originalLanguage, originalTitle, overview: String?
    var popularity: Double?
    var posterPath: String?
    var releaseDate: String?
    var revenue, runtime: Int?
    var spokenLanguages: [SpokenLanguage]?
    var status, tagline, title: String?
    var video: Bool?
    var voteAverage: Double?
    var voteCount: Int?
    var genres: [GenreModel]?
}

struct SpokenLanguage: Codable {
    var englishName, iso639_1, name: String?
}
