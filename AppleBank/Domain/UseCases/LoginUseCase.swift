//
//  LoginUseCase.swift
//  AppleBank
//
//  Created by Vijaya Durga on 24/12/26.
//

import Foundation

protocol LoginUseCase {
    func execute(username: String, password: String) async throws
}

struct DefaultLoginUseCase: LoginUseCase {
    private let auth: AuthRepository
    private let session: SessionRepository

    init(auth: AuthRepository, session: SessionRepository) {
        self.auth = auth
        self.session = session
    }

    func execute(username: String, password: String) async throws {
        let name = username.trimmingCharacters(in: .whitespaces)
        if name.isEmpty { throw LoginError.emptyUsername }
        if password.isEmpty { throw LoginError.emptyPassword }
        try await auth.authenticate(username: name, password: password)
        session.saveSession()
    }
}
