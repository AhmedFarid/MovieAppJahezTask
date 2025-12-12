//
//  MovieDetails.swift
//  MovieApp
//
//  Created by Farido on 10/12/2025.
//

import Foundation

struct MovieDetails: Identifiable {

    let id: Int?
    let title: String?
    let image: URL?
    let year: String?
    let genres: String?
    let overview: String?
    let homepage: String?
    let budget: String?
    let revenue: String?
    let spokenLanguages: String?
    let status: String?
    let runtime: String?

    init(id: Int?,
         title: String?,
         image: URL? = nil,
         year: String? = nil,
         genres: String? = nil,
         overview: String? = nil,
         homepage: String? = nil,
         budget: String? = nil,
         revenue: String? = nil,
         spokenLanguages: String? = nil,
         status: String? = nil,
         runtime: String? = nil) {

        self.id = id
        self.title = title
        self.image = image
        self.year = year
        self.genres = genres
        self.overview = overview
        self.homepage = homepage
        self.budget = budget
        self.revenue = revenue
        self.spokenLanguages = spokenLanguages
        self.status = status
        self.runtime = runtime

    }

    static func dummyMovie() -> MovieDetails {
        return MovieDetails(
            id: 10,
            title: "Fight Club",
            image: URL(string: "https://image.tmdb.org/t/p/w500/chpWmskl3aKm1aTZqUHRCtviwPy.jpg"),
            year: "1999-10-15",
            genres: "Drama",
            overview: "A ticking-time-bomb insomniac and a slippery soap salesman channel primal male aggression into a shocking new form of therapy. Their concept catches on, with underground \"fight clubs\" forming in every town, until an eccentric gets in the way and ignites an out-of-control spiral toward oblivion.",
            homepage: "http://www.foxmovies.com/movies/fight-club",
            budget: "63000000",
            revenue: "63000000",
            spokenLanguages: "English",
            status: "asd",
            runtime: "1500"
        )
    }

}

extension MovieDetails: Equatable {

    static func == (lhs: MovieDetails, rhs: MovieDetails) -> Bool {
        lhs.id == rhs.id
    }

}
