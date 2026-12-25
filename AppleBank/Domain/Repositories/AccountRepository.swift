//
//  AccountRepository.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation

protocol AccountRepository {
    func fetchAccounts() -> [Account]
}
