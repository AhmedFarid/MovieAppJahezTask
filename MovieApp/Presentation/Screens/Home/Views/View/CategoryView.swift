//
//  CategoryView.swift
//  MovieApp
//
//  Created by Farido on 10/12/2025.
//

import SwiftUI

struct CategoryView: View {
    let categories: [Genre]
    @Binding var selected: Int

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(categories, id: \.id) { category in
                    Text(category.name ?? "")
                        .font(.subheadline)
                        .padding(.vertical, 6)
                        .padding(.horizontal, 12)
                        .background(
                            selected == category.id
                            ? Color.yellow
                            : Color.gray.opacity(0.3)
                        )
                        .foregroundColor(selected == category.id ? .black : .white)
                        .cornerRadius(20)
                        .onTapGesture { selected = category.id ?? 0 }
                }
            }
            .padding(.horizontal, 5)
        }
    }
}
