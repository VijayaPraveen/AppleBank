//
//  ProfileViewModel.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class ProfileViewModel {
    private(set) var state: LoadState<Customer> = .idle

    @ObservationIgnored private let getCustomer: GetCustomerUseCase
    @ObservationIgnored private let onLogout: () -> Void

    init(getCustomer: GetCustomerUseCase, onLogout: @escaping () -> Void) {
        self.getCustomer = getCustomer
        self.onLogout = onLogout
    }

    func load() async {
        if state == .loading { return }
        if case .loaded = state { return }
        await fetch(forceRefresh: false)
    }

    func refresh() async {
        if state == .loading { return }
        await fetch(forceRefresh: true)
    }

    func logout() {
        onLogout()
    }

    private func fetch(forceRefresh: Bool) async {
        state = .loading
        do {
            state = .loaded(try await getCustomer.execute(forceRefresh: forceRefresh))
        } catch is CancellationError {
            state = .idle
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
