//
//  Movie.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

struct Movie: Identifiable {

    let id: Int?
    let name, description: String?
    let modified: String?
    let image: URL?
    let year: String?

    var safeDescription: String {
        if let description, !description.isEmpty {
            return description
        } else {
            return "No Description Found"
        }
    }

    init(id: Int?,
         name: String?,
         description: String? = nil,
         modified: String? = nil,
         image: URL? = nil,
         year: String? = nil) {
        self.id = id
        self.name = name
        self.description = description
        self.modified = modified
        self.image = image
        self.year = year
    }

    static func dummyMovie() -> Movie {
        return Movie(id: 1016181,
                     name: "Spider Man",
                     description: """
                         Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Iaculis nunc sed augue lacus viverra vitae congue. Arcu cursus euismod quis viverra nibh cras. Sapien eget mi proin sed. Interdum consectetur libero id faucibus nisl. Sed enim ut sem viverra aliquet eget sit amet. Elit sed vulputate mi sit. Libero volutpat sed cras ornare arcu dui. Orci a scelerisque purus semper eget duis at tellus. Ultrices sagittis orci a scelerisque. Tortor posuere ac ut consequat semper viverra nam libero. Tellus in hac habitasse platea. Nisl suscipit adipiscing bibendum est. Dignissim diam quis enim lobortis scelerisque fermentum dui faucibus. A erat nam at lectus urna duis convallis convallis. Enim neque volutpat ac tincidunt vitae semper quis. Facilisi nullam vehicula ipsum a arcu cursus. Sed augue lacus viverra vitae congue eu consequat ac felis.
                         """,
                     modified: "",
                     image: URL(string: "https://image.tmdb.org/t/p/w500/chpWmskl3aKm1aTZqUHRCtviwPy.jpg"),
                     year: "2000"
        )
    }

}

extension Movie: Equatable {

    static func == (lhs: Movie, rhs: Movie) -> Bool {
        lhs.id == rhs.id
    }

}
