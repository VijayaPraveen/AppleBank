//
//  LogoutUseCaseTests.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import XCTest
@testable import AppleBank

@MainActor
final class LogoutUseCaseTests: XCTestCase {
    func testLogoutClearsSessionAndCustomerCache() async {
        let session = MockSessionRepository()
        session.isSessionActive = true
        let customers = MockCustomerRepository()
        let useCase = DefaultLogoutUseCase(session: session, customers: customers)

        await useCase.execute()

        XCTAssertFalse(session.isSessionActive)
        XCTAssertEqual(session.clearCount, 1)
        XCTAssertEqual(customers.clearCount, 1)
    }

    func testRestoreSessionReflectsRepository() {
        let session = MockSessionRepository()
        let useCase = DefaultRestoreSessionUseCase(session: session)
        XCTAssertFalse(useCase.execute())
        session.isSessionActive = true
        XCTAssertTrue(useCase.execute())
    }
}
