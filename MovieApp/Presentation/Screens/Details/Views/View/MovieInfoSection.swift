//
//  DetailsItemView.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import SwiftUI
// MARK: - Info Section

struct MovieInfoSection: View {
    let homepage: String?
    let languages: String
    let status: String
    let runtime: String
    let budget: String
    let revenue: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if let homepage = homepage, !homepage.isEmpty {
                DetailRow(label: "Homepage:", value: homepage, isLink: true)
            }

            DetailRow(label: "Languages:", value: languages)

            HStack(spacing: 40) {
                DetailRow(label: "Status:", value: status)
                DetailRow(label: "Runtime:", value: runtime)
            }

            HStack(spacing: 40) {
                DetailRow(label: "Budget:", value: budget)
                DetailRow(label: "Revenue:", value: revenue)
            }
        }
        .padding(.horizontal, 16)
        .padding(.bottom, 20)
    }
}
