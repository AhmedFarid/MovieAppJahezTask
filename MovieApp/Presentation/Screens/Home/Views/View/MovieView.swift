//
//  MovieView.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//
import SwiftUI

struct MovieView: View {

    let movie: Movie

    var body: some View {
        NavigationLink(destination: MovieDetailsView(movieId: movie.id ?? 0)) {
            VStack(alignment: .leading, spacing: 6) {
                CachedImageView(movie.image)
                    .frame(height: 180)
                    .clipped()
                    .cornerRadius(6)

                Text(movie.name ?? "")
                    .font(.headline)
                    .foregroundColor(.white)
                    .lineLimit(2)

                Text(movie.year ?? "")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(8)
            .background(Color.black)
            .cornerRadius(8)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct SectionHeaderView: View {
    let title: String

    var body: some View {
        Text(title)
            .font(.largeTitle.bold())
            .foregroundColor(.yellow)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    MovieView(movie: Movie.dummyMovie())
}
