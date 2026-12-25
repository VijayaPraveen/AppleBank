//
//  AppViewModel.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation
import Observation

/// Owns the app-level flow: launching -> logged out / logged in.
@MainActor
@Observable
final class AppViewModel {
    enum Phase: Equatable {
        case launching, loggedOut, loggedIn
    }

    private(set) var phase: Phase = .launching

    @ObservationIgnored private let restoreSession: RestoreSessionUseCase
    @ObservationIgnored private let logoutUseCase: LogoutUseCase

    init(restoreSession: RestoreSessionUseCase, logout: LogoutUseCase) {
        self.restoreSession = restoreSession
        self.logoutUseCase = logout
    }

    /// Synchronous restore, so there is no artificial delay on launch.
    func start() {
        phase = restoreSession.execute() ? .loggedIn : .loggedOut
    }

    func didLogin() {
        phase = .loggedIn
    }

    func logout() async {
        await logoutUseCase.execute()
        phase = .loggedOut
    }
}
