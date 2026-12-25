//
//  GetAccountUseCase.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation

protocol GetAccountsUseCase {
    func execute() -> [Account]
}

struct DefaultGetAccountsUseCase: GetAccountsUseCase {
    private let repository: AccountRepository

    init(repository: AccountRepository) { self.repository = repository }

    func execute() -> [Account] { repository.fetchAccounts() }
}
