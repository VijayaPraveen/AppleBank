//
//  GetCustomerUseCase.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation

protocol GetCustomerUseCase {
    func execute(forceRefresh: Bool) async throws -> Customer
}

struct DefaultGetCustomerUseCase: GetCustomerUseCase {
    private let repository: CustomerRepository

    init(repository: CustomerRepository) { self.repository = repository }

    func execute(forceRefresh: Bool = false) async throws -> Customer {
        try await repository.fetchCustomer(forceRefresh: forceRefresh)
    }
}
