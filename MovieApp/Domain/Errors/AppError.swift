//
//  AppError.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

enum AppError: Error, Equatable {
    case networkError(String)
    case parsingError(String)
    case serverError(String)
    case unknownError(String)
    case localDataFetchError(String)
}
