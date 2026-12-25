//
//  HomeViewModel.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class HomeViewModel {
    private(set) var state: LoadState<Customer> = .idle
    let accounts: [AccountItem]

    @ObservationIgnored private let getCustomer: GetCustomerUseCase

    init(getCustomer: GetCustomerUseCase, getAccounts: GetAccountsUseCase) {
        self.getCustomer = getCustomer
        self.accounts = getAccounts.execute().map(AccountItem.init)
    }

    var welcomeText: String? {
        if case .loaded(let customer) = state { return "Welcome, \(customer.name)" }
        return nil
    }

    /// Repository caching makes repeated calls free; only runs the request when not yet loaded.
    func load() async {
        if state == .loading { return }
        if case .loaded = state { return }
        await fetch(forceRefresh: false)
    }

    /// Pull to refresh and retry.
    func refresh() async {
        if state == .loading { return }
        await fetch(forceRefresh: true)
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
