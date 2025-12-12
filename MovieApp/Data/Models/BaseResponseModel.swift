//
//  BaseResponseModel.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

protocol ResponseProtocol {
    associatedtype DataType
    var data: DataType { get }
}

struct BaseResponseModel <T: Codable>: Codable, ResponseProtocol {
    let code: Int
    let status: String
    let data: T
}

