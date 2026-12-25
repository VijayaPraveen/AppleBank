//
//  LoginViewModelTests.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import XCTest
@testable import AppleBank

@MainActor
final class LoginViewModelTests: XCTestCase {
    func testSuccessfulLoginReturnsTrueAndClearsPassword() async {
        let useCase = MockLoginUseCase()
        let vm = LoginViewModel(loginUseCase: useCase)
        vm.username = "testuser"
        vm.password = "Password123"

        let ok = await vm.login()

        XCTAssertTrue(ok)
        XCTAssertNil(vm.errorMessage)
        XCTAssertEqual(vm.password, "")
        XCTAssertEqual(useCase.receivedCredentials?.0, "testuser")
        XCTAssertFalse(vm.isLoading)
    }

    func testInvalidCredentialsShowsErrorMessage() async {
        let useCase = MockLoginUseCase()
        useCase.error = LoginError.invalidCredentials
        let vm = LoginViewModel(loginUseCase: useCase)
        vm.username = "testuser"
        vm.password = "wrong"

        let ok = await vm.login()

        XCTAssertFalse(ok)
        XCTAssertEqual(vm.errorMessage, "Incorrect username or password.")
        XCTAssertEqual(vm.password, "wrong")
    }

    func testValidationErrorIsSurfaced() async {
        let useCase = MockLoginUseCase()
        useCase.error = LoginError.emptyUsername
        let vm = LoginViewModel(loginUseCase: useCase)

        let ok = await vm.login()

        XCTAssertFalse(ok)
        XCTAssertEqual(vm.errorMessage, "Please enter your username.")
    }

    func testErrorIsClearedOnNextAttempt() async {
        let useCase = MockLoginUseCase()
        useCase.error = LoginError.invalidCredentials
        let vm = LoginViewModel(loginUseCase: useCase)
        _ = await vm.login()
        XCTAssertNotNil(vm.errorMessage)

        useCase.error = nil
        _ = await vm.login()
        XCTAssertNil(vm.errorMessage)
    }
}
