//
//  UsersAPIClient.swift
//  AppleBank
//
//  Created by Vijaya Durga on 24/12/26.
//

import Foundation

protocol CustomerRemoteDataSource: Sendable {
    func fetchUsers() async throws -> [CustomerDTO]
}

/// Talks to the public JSONPlaceholder Users API (GET /users).
struct UsersAPIClient: CustomerRemoteDataSource {
    static let usersURL = URL(string: "https://jsonplaceholder.typicode.com/users")!

    private let client: HTTPClient
    private let url: URL

    init(client: HTTPClient = URLSession.shared, url: URL = UsersAPIClient.usersURL) {
        self.client = client
        self.url = url
    }

    func fetchUsers() async throws -> [CustomerDTO] {
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.timeoutInterval = 15

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await client.load(request)
        } catch {
            throw CustomerError.network(error.localizedDescription)
        }

        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw CustomerError.invalidResponse
        }
        guard let users = try? JSONDecoder().decode([CustomerDTO].self, from: data) else {
            throw CustomerError.invalidResponse
        }
        return users
    }
}
