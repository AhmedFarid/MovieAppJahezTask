//
//  DetailRow.swift
//  MovieApp
//
//  Created by Farido on 12/12/2025.
//

import SwiftUI

// MARK: - Detail Row
struct DetailRow: View {
    let label: String
    let value: String
    var isLink: Bool = false

    var body: some View {
        HStack(alignment: .top, spacing: 4) {
            Text(label)
                .font(.subheadline)
                .foregroundColor(.white)

            if isLink, let url = URL(string: value) {
                Link(destination: url) {
                    Text(value)
                        .font(.subheadline)
                        .foregroundColor(.blue)
                        .underline()
                        .lineLimit(1)
                }
            } else {
                Text(value)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
        }
    }
}

#Preview {
    NavigationStack {
        MovieDetailsView(movieId: 568124)
    }
}
