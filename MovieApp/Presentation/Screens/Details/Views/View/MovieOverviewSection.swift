//
//  MovieOverviewSection.swift
//  MovieApp
//
//  Created by Farido on 12/12/2025.
//

import SwiftUI

// MARK: - Overview Section
struct MovieOverviewSection: View {
    let overview: String

    var body: some View {
        Text(overview)
            .font(.body)
            .foregroundColor(.white)
            .lineSpacing(4)
            .padding(.horizontal, 16)
    }
}

