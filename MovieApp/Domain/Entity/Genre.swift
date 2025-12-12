//
//  Genre.swift
//  MovieApp
//
//  Created by Farido on 10/12/2025.
//

import Foundation

struct Genre: Identifiable {
    
    let id: Int?
    let name: String?
    
    init(id: Int?,
         name: String?) {
        self.id = id
        self.name = name
    }
    
    static func dummyMovie() -> Genre {
        return Genre(id: 1016181,
                     name: "Spider Man"
        )
    }
    
}

extension Genre: Equatable {
    static func == (lhs: Genre, rhs: Genre) -> Bool {
        lhs.id == rhs.id
    }
    
}
