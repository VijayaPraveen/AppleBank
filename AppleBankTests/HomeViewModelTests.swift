//
//  HomeViewModelTests.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import XCTest
@testable import AppleBank

@MainActor
final class HomeViewModelTests: XCTestCase {
    private func makeSUT(_ customer: MockGetCustomerUseCase) -> HomeViewModel {
        HomeViewModel(getCustomer: customer, getAccounts: MockGetAccountsUseCase())
    }

    func testInitialStateIsIdleWithMappedAccounts() {
        let vm = makeSUT(MockGetCustomerUseCase())
        XCTAssertEqual(vm.state, .idle)
        XCTAssertNil(vm.welcomeText)
        XCTAssertEqual(vm.accounts.count, 2)
        XCTAssertEqual(vm.accounts[0].title, "Current Account")
        XCTAssertEqual(vm.accounts[0].maskedNumber, "**** 1234")
        XCTAssertEqual(vm.accounts[0].balance, "£5,250.00")
    }

    func testLoadSuccessProducesLoadedStateAndWelcomeText() async {
        let vm = makeSUT(MockGetCustomerUseCase())
        await vm.load()
        XCTAssertEqual(vm.state, .loaded(.sample))
        XCTAssertEqual(vm.welcomeText, "Welcome, Leanne Graham")
    }

    func testLoadFailureProducesFailedState() async {
        let useCase = MockGetCustomerUseCase()
        useCase.results = [.failure(CustomerError.invalidResponse)]
        let vm = makeSUT(useCase)
        await vm.load()
        XCTAssertEqual(vm.state, .failed(CustomerError.invalidResponse.errorDescription!))
        XCTAssertNil(vm.welcomeText)
    }

    func testLoadIsNotRepeatedOnceLoaded() async {
        let useCase = MockGetCustomerUseCase()
        let vm = makeSUT(useCase)
        await vm.load()
        await vm.load()
        XCTAssertEqual(useCase.callCount, 1)
    }

    func testRefreshForcesReloadAndRetryRecoversFromFailure() async {
        let useCase = MockGetCustomerUseCase()
        useCase.results = [.failure(CustomerError.network("offline")), .success(.sample)]
        let vm = makeSUT(useCase)
        await vm.load()
        guard case .failed = vm.state else { return XCTFail("Expected failure") }

        await vm.refresh()

        XCTAssertEqual(vm.state, .loaded(.sample))
        XCTAssertEqual(useCase.forceRefreshValues, [false, true])
    }
}
