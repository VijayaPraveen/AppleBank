//
//  LogoutUseCase.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation

protocol LogoutUseCase {
    func execute() async
}

struct DefaultLogoutUseCase: LogoutUseCase {
    private let session: SessionRepository
    private let customers: CustomerRepository

    init(session: SessionRepository, customers: CustomerRepository) {
        self.session = session
        self.customers = customers
    }

    func execute() async {
        session.clearSession()
        await customers.clearCache()
    }
}
