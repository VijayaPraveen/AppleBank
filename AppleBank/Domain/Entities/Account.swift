//
//  Account.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation

enum AccountType: String, Equatable {
    case current = "Current Account"
    case savings = "Savings Account"
    case creditCard = "Credit Card"
}

struct Account: Identifiable, Equatable {
    let id: UUID
    let type: AccountType
    let maskedNumber: String
    let balance: Decimal

    init(id: UUID = UUID(), type: AccountType, maskedNumber: String, balance: Decimal) {
        self.id = id
        self.type = type
        self.maskedNumber = maskedNumber
        self.balance = balance
    }
}
