//
//  CustomerRepository.swift
//  AppleBank
//
//  Created by Vijaya Durga on 24/12/26.
//

import Foundation

protocol CustomerRepository: Sendable {
    /// Returns the signed-in customer. A cached value is returned unless `forceRefresh` is true.
    func fetchCustomer(forceRefresh: Bool) async throws -> Customer
    func clearCache() async
}
