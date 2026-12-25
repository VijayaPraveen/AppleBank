//
//  AppContainer.swift
//  AppleBank
//
//  Created by Vijaya Durga on 24/12/26.
//

import Foundation

/// Composition root: wires data -> domain -> presentation.
@MainActor
final class AppContainer {
    let appViewModel: AppViewModel

    private let loginUseCase: LoginUseCase
    private let getCustomer: GetCustomerUseCase
    private let getAccounts: GetAccountsUseCase

    init(
        remote: CustomerRemoteDataSource? = nil,
        auth: AuthRepository? = nil,
        accounts: AccountRepository? = nil,
        session: SessionRepository? = nil
    ) {
        let remoteDataSource = remote ?? UsersAPIClient()
        let authRepository = auth ?? MockAuthRepository()
        let accountRepository = accounts ?? MockAccountRepository()
        let sessionRepository = session ?? UserDefaultsSessionRepository()
        
        let customers = CustomerRepositoryImpl(remote: remoteDataSource)
        loginUseCase = DefaultLoginUseCase(auth: authRepository, session: sessionRepository)
        getCustomer = DefaultGetCustomerUseCase(repository: customers)
        getAccounts = DefaultGetAccountsUseCase(repository: accountRepository)
        appViewModel = AppViewModel(
            restoreSession: DefaultRestoreSessionUseCase(session: sessionRepository),
            logout: DefaultLogoutUseCase(session: sessionRepository, customers: customers)
        )
    }

    func makeLoginViewModel() -> LoginViewModel {
        LoginViewModel(loginUseCase: loginUseCase)
    }

    func makeMainTabViewModel() -> MainTabViewModel {
        MainTabViewModel(
            home: HomeViewModel(getCustomer: getCustomer, getAccounts: getAccounts),
            profile: ProfileViewModel(getCustomer: getCustomer, onLogout: { [appViewModel] in
                Task { await appViewModel.logout() }
            })
        )
    }
}
