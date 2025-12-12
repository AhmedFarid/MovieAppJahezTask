//
//  MovieGridView.swift
//  MovieApp
//
//  Created by Farido on 10/12/2025.
//

import SwiftUI

struct MovieGridView: View {
    let movies: [Movie]
    let onItemAppear: (Movie) -> Void

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        LazyVGrid(columns: columns, spacing: 15) {
            ForEach(movies, id: \.id) { movie in

                MovieView(movie: movie)
                    .onAppear {
                        onItemAppear(movie)
                    }
            }
        }
    }
}
