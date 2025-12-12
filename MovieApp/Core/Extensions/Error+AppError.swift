//
//  Error+AppError.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

extension Error {
    var toAppError: AppError {
        if self is NetworkError {
            return .networkError("errorWhileFetchingData")
        }
        return AppError.unknownError("unknownError")
    }
}
