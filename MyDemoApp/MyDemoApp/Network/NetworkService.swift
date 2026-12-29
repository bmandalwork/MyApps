//
//  NetworkService.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import Foundation

struct Endpoint {
    enum Method: String { case get = "GET", post = "POST", put = "PUT", delete = "DELETE" }

    let path: String
    var method: Method = .get
    var headers: [String: String] = [:]
    var body: Data?
}

protocol NetworkService {
    func send<T: Decodable>(_ endpoint: Endpoint) async throws -> T
}

/// The only place that talks to URLSession. An actor, so headers can be changed safely.
actor URLSessionNetworkService {
    private let baseURL: URL
    private let session: URLSession
    private var headers: [String: String]
    
    init(baseURL: URL, session: URLSession = .shared,
         headers: [String: String] = ["Accept": "application/json"]) {
        self.baseURL = baseURL
        self.session = session
        self.headers = headers
    }
    
    /// For example an auth token. Pass nil to remove a header.
    func setHeader(_ value: String?, for field: String) {
        headers[field] = value
    }
    
    func makeRequest(for endpoint: Endpoint) -> URLRequest {
        var request = URLRequest(url: baseURL.appendingPathComponent(endpoint.path))
        request.httpMethod = endpoint.method.rawValue
        request.httpBody = endpoint.body
        // Endpoint headers win over the common ones.
        request.allHTTPHeaderFields = headers.merging(endpoint.headers) { _, new in new }
        return request
    }
}

extension URLSessionNetworkService: NetworkService {
    
    func send<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        let (data, response) = try await session.data(for: makeRequest(for: endpoint))
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode(T.self, from: data)
    }
}
