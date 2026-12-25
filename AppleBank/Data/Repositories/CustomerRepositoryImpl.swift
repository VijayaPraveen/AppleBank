//
//  CustomerRepositoryImpl.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation

/// Uses the first returned user as the signed-in customer and caches it for the session,
/// de-duplicating concurrent requests so tabs never trigger repeat network calls.
actor CustomerRepositoryImpl: CustomerRepository {
    private let remote: CustomerRemoteDataSource
    private var cached: Customer?
    private var inFlight: Task<Customer, Error>?

    init(remote: CustomerRemoteDataSource) {
        self.remote = remote
    }

    func fetchCustomer(forceRefresh: Bool) async throws -> Customer {
        if !forceRefresh, let cached { return cached }
        if let inFlight { return try await inFlight.value }

        let remote = self.remote
        let task = Task<Customer, Error> {
            guard let first = try await remote.fetchUsers().first else { throw CustomerError.noCustomers }
            return first.toDomain()
        }
        inFlight = task
        defer { inFlight = nil }

        let customer = try await task.value
        cached = customer
        return customer
    }

    func clearCache() {
        cached = nil
    }
}
