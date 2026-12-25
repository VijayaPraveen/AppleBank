//
//  LoginViewModel.swift
//  AppleBank
//
//  Created by Vijaya Durga on 24/12/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class LoginViewModel {
    var username = ""
    var password = ""
    private(set) var errorMessage: String?
    private(set) var isLoading = false

    @ObservationIgnored private let loginUseCase: LoginUseCase

    init(loginUseCase: LoginUseCase) {
        self.loginUseCase = loginUseCase
    }

    /// Returns true when login succeeded.
    func login() async -> Bool {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }
        do {
            try await loginUseCase.execute(username: username, password: password)
            password = ""
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
}
