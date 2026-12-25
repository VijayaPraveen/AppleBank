//
//  MockAuthRepository.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation

/// Mock authentication; the password is never stored.
struct MockAuthRepository: AuthRepository {
    static let validUsername = "testuser"
    static let validPassword = "Password123"

    func authenticate(username: String, password: String) async throws {
        guard username == Self.validUsername, password == Self.validPassword else {
            throw LoginError.invalidCredentials
        }
    }
}
