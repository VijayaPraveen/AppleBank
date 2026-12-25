//
//  AppViewModelTests.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import XCTest
@testable import AppleBank

@MainActor
final class AppViewModelTests: XCTestCase {
    func testStartsInLaunchingPhase() {
        let vm = AppViewModel(restoreSession: MockRestoreSessionUseCase(), logout: MockLogoutUseCase())
        XCTAssertEqual(vm.phase, .launching)
    }

    func testStartWithoutSessionGoesToLogin() {
        let vm = AppViewModel(restoreSession: MockRestoreSessionUseCase(), logout: MockLogoutUseCase())
        vm.start()
        XCTAssertEqual(vm.phase, .loggedOut)
    }

    func testStartWithActiveSessionGoesToHome() {
        let restore = MockRestoreSessionUseCase()
        restore.isActive = true
        let vm = AppViewModel(restoreSession: restore, logout: MockLogoutUseCase())
        vm.start()
        XCTAssertEqual(vm.phase, .loggedIn)
    }

    func testDidLoginMovesToLoggedIn() {
        let vm = AppViewModel(restoreSession: MockRestoreSessionUseCase(), logout: MockLogoutUseCase())
        vm.start()
        vm.didLogin()
        XCTAssertEqual(vm.phase, .loggedIn)
    }

    func testLogoutRunsUseCaseAndReturnsToLogin() async {
        let logout = MockLogoutUseCase()
        let vm = AppViewModel(restoreSession: MockRestoreSessionUseCase(), logout: logout)
        vm.didLogin()
        await vm.logout()
        XCTAssertEqual(logout.callCount, 1)
        XCTAssertEqual(vm.phase, .loggedOut)
    }
}
