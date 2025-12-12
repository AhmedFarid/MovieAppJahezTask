//
//  NetworkManager.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import Foundation

protocol NetworkManager {
    func makeRequest(with requestData: RequestProtocol) async throws -> Data
}

class DefaultNetworkManager: NetworkManager {
    private let urlSession: URLSession

    init(urlSession: URLSession = URLSession.shared) {
        self.urlSession = urlSession
    }

    func makeRequest(with requestData: any RequestProtocol) async throws -> Data {
        let request = try requestData.request()
        var responseStatusCode: Int?
        do {
            let (data, response) = try await urlSession.data(for: request)
            guard let httpResponse = response as? HTTPURLResponse,
                  httpResponse.statusCode == 200 else {
                responseStatusCode = (response as? HTTPURLResponse)?.statusCode
                throw NetworkError.invalidServerResponse
            }
            logSuccess(request)
            return data
        } catch {
            logError(responseStatusCode, request, error)
            throw error
        }
    }

    private func logSuccess(_ request: URLRequest) {
        print("""
                                    ✅ [\(200)] [\(request.httpMethod  ?? "")]
                                    """)
    }

    private func logError(_ responseStatusCode: Int?, _ request: URLRequest, _ error: Error) {
        print("""
                                    🛑 [Error] [\(responseStatusCode ?? 0)] [\(request.httpMethod  ?? "")] \
                                     Error Type: \(error.localizedDescription)
                                    """)
    }
}
