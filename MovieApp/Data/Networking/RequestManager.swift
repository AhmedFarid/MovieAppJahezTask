//
//  RequestManager.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

protocol RequestManager {
    var networkManger: NetworkManager { get }
    var parser: DataParser { get }
    func makeRequest<T: Decodable>(with requestData: RequestProtocol) async throws -> T
}

class DefaultRequestManager: RequestManager {
    let networkManger: NetworkManager

    init(networkManger: NetworkManager) {
        self.networkManger = networkManger
    }

    func makeRequest<T>(with requestData: any RequestProtocol) async throws -> T where T : Decodable {
        let data = try await networkManger.makeRequest(with: requestData)
        let decoded: T = try parser.parse(data: data)
        return decoded
    }
}

extension RequestManager {
    var parser: DataParser {
        return DefaultDataParser()
    }
}
