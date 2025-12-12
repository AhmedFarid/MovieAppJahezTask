//
//  MovieDetailsHeaderView.swift
//  MovieApp
//
//  Created by Farido on 12/12/2025.
//

import SwiftUI

// MARK: - Header View
struct MovieDetailsHeaderView: View {
    let backdropPath: URL?
    let onBackTapped: () -> Void

    var body: some View {
        ZStack(alignment: .topLeading) {
            BackdropImageView(backdropPath: backdropPath)
            HeaderButtonsView(onBackTapped: onBackTapped)
        }
    }
}

struct BackdropImageView: View {
    let backdropPath: URL?

    var body: some View {
        Group {
            if let backdropPath = backdropPath {
                CachedImageView(backdropPath)
            } else {
                Rectangle().fill(Color.gray.opacity(0.3))
            }
        }
        .frame(height: 400)
        .clipped()
    }
}
