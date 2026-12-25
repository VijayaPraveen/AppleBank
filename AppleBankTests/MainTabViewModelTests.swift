//
//  MainTabViewModelTests.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import XCTest
@testable import AppleBank

@MainActor
final class MainTabViewModelTests: XCTestCase {
    func testDefaultsToHomeAndSwitchesTabs() {
        let vm = MainTabViewModel(
            home: HomeViewModel(getCustomer: MockGetCustomerUseCase(), getAccounts: MockGetAccountsUseCase()),
            profile: ProfileViewModel(getCustomer: MockGetCustomerUseCase(), onLogout: {})
        )
        XCTAssertEqual(vm.selection, .home)
        vm.selection = .profile
        XCTAssertEqual(vm.selection, .profile)
    }

    func testChildViewModelsAreStableAcrossTabSwitches() async {
        let useCase = MockGetCustomerUseCase()
        let vm = MainTabViewModel(
            home: HomeViewModel(getCustomer: useCase, getAccounts: MockGetAccountsUseCase()),
            profile: ProfileViewModel(getCustomer: useCase, onLogout: {})
        )
        await vm.home.load()
        vm.selection = .payments
        vm.selection = .home
        await vm.home.load()
        XCTAssertEqual(useCase.callCount, 1)
    }
}
