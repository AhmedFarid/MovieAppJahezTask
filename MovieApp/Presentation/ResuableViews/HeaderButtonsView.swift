//
//  HeaderButtonsView.swift
//  MovieApp
//
//  Created by Farido on 12/12/2025.
//

import SwiftUI

struct HeaderButtonsView: View {
    let onBackTapped: () -> Void

    var body: some View {
        HStack {
            CircleButton(icon: "arrow.left", action: onBackTapped)
            Spacer()
            CircleButton(icon: "square.and.arrow.up", action: {})
        }
        .padding()
    }
}

struct CircleButton: View {
    let icon: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.white)
                .padding(12)
                .background(Color.black.opacity(0.6))
                .clipShape(Circle())
        }
    }
}
