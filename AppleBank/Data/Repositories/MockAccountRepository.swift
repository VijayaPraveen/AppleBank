//
//  MockAccountRepository.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation

/// JSONPlaceholder has no banking data, so accounts are mocked locally.
struct MockAccountRepository: AccountRepository {
    func fetchAccounts() -> [Account] {
        [
            Account(type: .current, maskedNumber: "**** 1234", balance: 5250.00),
            Account(type: .savings, maskedNumber: "**** 5678", balance: 12750.00),
            Account(type: .creditCard, maskedNumber: "**** 9012", balance: 1200.00)
        ]
    }
}
