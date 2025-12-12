//
//  MoviesDetailsEntity+DomainMappers.swift
//  MovieApp
//
//  Created by Farido on 10/12/2025.
//

import Foundation

extension MovieDetailsModel: DomainMapper {
    typealias EntityType = MovieDetails

    func toDomain() -> MovieDetails {
        return MovieDetails(
            id: id,
            title: title,
            image: URL(string: "\(APIConstants.baseImageUrl)\(posterPath ?? "")"),
            year: releaseDate,
            genres: genres?.compactMap{$0.name}.joined(separator: "/"),
            overview: overview,
            homepage: homepage,
            budget: formatCurrency(budget ?? 0),
            revenue: formatCurrency(revenue ?? 0),
            spokenLanguages: spokenLanguages?.compactMap{$0.name}.joined(separator: "/"),
            status: status,
            runtime: "\(runtime ?? 0) minutes"
        )
    }

    private func formatCurrency(_ amount: Int) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = "$"
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: amount)) ?? "$\(amount)"
    }
}
