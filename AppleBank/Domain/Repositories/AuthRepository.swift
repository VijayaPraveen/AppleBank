//
//  AuthRepository.swift
//  AppleBank
//
//  Created by Vijaya Durga on 24/12/26.
//

import Foundation

protocol AuthRepository {
    /// Throws `LoginError.invalidCredentials` when the credentials are rejected.
    func authenticate(username: String, password: String) async throws
}
