//
//  RequestProtocol.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//
import Foundation

protocol RequestProtocol {
    var path: String { get }
    var requestType: RequestType { get }
    var headers: [String: String] { get }
    var params: [String: Any] { get }
    var urlParams: [String: String?] { get }
}

extension RequestProtocol {
    var host: String {
        return APIConstants.baseURL
    }

    var params: [String: Any] {
        return [:]
    }

    var urlParams: [String: String?] {
        return [:]
    }

    var headers: [String: String] {
        [:]
    }

    func request() throws -> URLRequest {
        var components = URLComponents()
        components.scheme = "https"
        components.host = host
        components.path = path

        var queryParamsList: [URLQueryItem] = []

        if !urlParams.isEmpty {
            queryParamsList.append(contentsOf: urlParams.map { URLQueryItem(name: $0, value: $1) })
        }

        components.queryItems = queryParamsList

        guard let url = components.url else {throw NetworkError.invalidURL}

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = requestType.rawValue

        if !headers.isEmpty {
            urlRequest.allHTTPHeaderFields = headers
        }

        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJmZWZiZDNhODA5ZTRjZjgyZGE1N2Q2YjhiNjdmNzE0ZiIsIm5iZiI6MTcxMTgxMjA5NS4xNjUsInN1YiI6IjY2MDgyZGZmZDRmZTA0MDE3YzI5NjkzYiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.ovdsiwzIpa2_mCjjEVertXbLJ_6_40zOqpK3tPVPBpA", forHTTPHeaderField: "Authorization")

        if !params.isEmpty {
            urlRequest.httpBody = try JSONSerialization.data(withJSONObject: params)
        }

        print("🚀 [REQUEST] [\(requestType.rawValue)]")

        return urlRequest
    }
}
