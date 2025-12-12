//
//  CategoryView.swift
//  MovieApp
//
//  Created by Farido on 10/12/2025.
//

import SwiftUI

struct CategoryView: View {
    let categories: [String]
        @Binding var selected: String

        var body: some View {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(categories, id: \.self) { category in
                        Text(category)
                            .font(.subheadline)
                            .padding(.vertical, 6)
                            .padding(.horizontal, 12)
                            .background(
                                selected == category
                                ? Color.yellow
                                : Color.gray.opacity(0.3)
                            )
                            .foregroundColor(selected == category ? .black : .white)
                            .cornerRadius(20)
                            .onTapGesture { selected = category }
                    }
                }
                .padding(.horizontal, 5)
            }
        }
}
