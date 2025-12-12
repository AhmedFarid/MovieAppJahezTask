//
//  MovieDetailsView.swift
//  MovieApp
//
//  Created by Farido on 12/12/2025.
//

import SwiftUI

struct MovieDetailsView: View {
    let movieId: Int
    @StateObject private var viewModel = Resolver.shared.resolve(DetailsViewModel.self)
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            if let movieDetail = viewModel.movieDetail {
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        MovieDetailsHeaderView(
                            backdropPath: movieDetail.image,
                            onBackTapped: { dismiss() }
                        )
                        MovieDetailsContentView(viewModel: viewModel)
                    }
                }
            }
        }
        .background(Color.black.ignoresSafeArea())
        .navigationBarHidden(true)
        .task {
            await viewModel.loadMovie(movieId: movieId)
        }
    }
}

// MARK: - Content View
struct MovieDetailsContentView: View {
    let viewModel: DetailsViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            MovieHeaderSection(
                posterPath: viewModel.movieDetail?.image,
                title: viewModel.movieDetail?.title ?? "",
                genres: viewModel.movieDetail?.genres ?? ""
            )

            MovieOverviewSection(overview: viewModel.movieDetail?.overview ?? "")

            MovieInfoSection(
                homepage: viewModel.movieDetail?.homepage ?? "",
                languages: viewModel.movieDetail?.spokenLanguages ?? "",
                status: viewModel.movieDetail?.status ?? "N/A",
                runtime: viewModel.movieDetail?.runtime ?? "",
                budget: viewModel.movieDetail?.budget ?? "",
                revenue: viewModel.movieDetail?.revenue ?? ""
            )
        }
    }
}

// MARK: - Header Section
struct MovieHeaderSection: View {
    let posterPath: URL?
    let title: String
    let genres: String

    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            PosterImageView(posterPath: posterPath)

            VStack(alignment: .leading, spacing: 8) {
                Text(title)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)

                Text(genres)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 16)
    }
}

struct PosterImageView: View {
    let posterPath: URL?

    var body: some View {
        Group {
            if let posterPath = posterPath {
                CachedImageView(posterPath)
            } else {
                Rectangle().fill(Color.gray.opacity(0.3))
            }
        }
        .frame(width: 100, height: 150)
        .cornerRadius(8)
    }
}

