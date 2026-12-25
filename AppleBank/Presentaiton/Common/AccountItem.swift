//
//  AccountItem.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation

/// Display-ready representation of an account, so views contain no formatting logic.
struct AccountItem: Identifiable, Equatable {
    let id: UUID
    let title: String
    let maskedNumber: String
    let balance: String
    let accessibilityLabel: String

    init(_ account: Account) {
        id = account.id
        title = account.type.rawValue
        maskedNumber = account.maskedNumber
        balance = Self.formatter.string(from: account.balance as NSDecimalNumber) ?? "\(account.balance)"
        accessibilityLabel = "\(account.type.rawValue), account ending \(account.maskedNumber.suffix(4)), balance \(balance)"
    }

    private static let formatter: NumberFormatter = {
        let f = NumberFormatter()
        f.numberStyle = .currency
        f.currencyCode = "GBP"
        f.locale = Locale(identifier: "en_GB")
        return f
    }()
}
