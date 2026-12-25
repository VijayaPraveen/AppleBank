//
//  ProfileViewModelTests.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import XCTest
@testable import AppleBank

@MainActor
final class ProfileViewModelTests: XCTestCase {
    func testLoadSuccess() async {
        let vm = ProfileViewModel(getCustomer: MockGetCustomerUseCase(), onLogout: {})
        await vm.load()
        XCTAssertEqual(vm.state, .loaded(.sample))
    }

    func testLoadFailure() async {
        let useCase = MockGetCustomerUseCase()
        useCase.results = [.failure(CustomerError.noCustomers)]
        let vm = ProfileViewModel(getCustomer: useCase, onLogout: {})
        await vm.load()
        XCTAssertEqual(vm.state, .failed(CustomerError.noCustomers.errorDescription!))
    }

    func testRefreshRequestsForceRefresh() async {
        let useCase = MockGetCustomerUseCase()
        let vm = ProfileViewModel(getCustomer: useCase, onLogout: {})
        await vm.load()
        await vm.refresh()
        XCTAssertEqual(useCase.forceRefreshValues, [false, true])
    }

    func testLogoutInvokesCallback() {
        var loggedOut = false
        let vm = ProfileViewModel(getCustomer: MockGetCustomerUseCase(), onLogout: { loggedOut = true })
        vm.logout()
        XCTAssertTrue(loggedOut)
    }
}
