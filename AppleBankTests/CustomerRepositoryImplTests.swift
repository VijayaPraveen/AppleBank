//
//  CustomerRepositoryImplTests.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import XCTest
@testable import AppleBank

@MainActor
final class CustomerRepositoryImplTests: XCTestCase {
    func testMapsFirstUserToDomainCustomer() async throws {
        let repo = CustomerRepositoryImpl(remote: MockRemoteDataSource())
        let customer = try await repo.fetchCustomer(forceRefresh: false)
        let expected = Customer.sample
        XCTAssertEqual(customer, expected)
    }

    func testCachedCustomerAvoidsSecondNetworkCall() async throws {
        let remote = MockRemoteDataSource()
        let repo = CustomerRepositoryImpl(remote: remote)
        _ = try await repo.fetchCustomer(forceRefresh: false)
        _ = try await repo.fetchCustomer(forceRefresh: false)
        XCTAssertEqual(remote.callCount, 1)
    }

    func testForceRefreshAndClearCacheHitNetworkAgain() async throws {
        let remote = MockRemoteDataSource()
        let repo = CustomerRepositoryImpl(remote: remote)
        _ = try await repo.fetchCustomer(forceRefresh: false)
        _ = try await repo.fetchCustomer(forceRefresh: true)
        XCTAssertEqual(remote.callCount, 2)
        await repo.clearCache()
        _ = try await repo.fetchCustomer(forceRefresh: false)
        XCTAssertEqual(remote.callCount, 3)
    }

    func testConcurrentRequestsShareOneNetworkCall() async throws {
        let remote = MockRemoteDataSource()
        let repo = CustomerRepositoryImpl(remote: remote)
        async let a = repo.fetchCustomer(forceRefresh: false)
        async let b = repo.fetchCustomer(forceRefresh: false)
        _ = try await (a, b)
        let actualCallCount = remote.callCount
        XCTAssertEqual(actualCallCount, 1)
    }

    func testEmptyUserListThrowsNoCustomers() async {
        let remote = MockRemoteDataSource()
        remote.result = .success([])
        let repo = CustomerRepositoryImpl(remote: remote)
        do {
            _ = try await repo.fetchCustomer(forceRefresh: false)
            XCTFail("Expected error")
        } catch {
            XCTAssertEqual(error as? CustomerError, .noCustomers)
        }
    }

    func testFailureIsNotCached() async throws {
        let remote = MockRemoteDataSource()
        remote.result = .failure(CustomerError.invalidResponse)
        let repo = CustomerRepositoryImpl(remote: remote)
        do { _ = try await repo.fetchCustomer(forceRefresh: false) } catch {}

        remote.result = .success([CustomerDTO(id: 1, name: "Leanne Graham", username: "Bret", email: "Sincere@april.biz")])
        let customer = try await repo.fetchCustomer(forceRefresh: false)
        XCTAssertEqual(customer, .sample)
        XCTAssertEqual(remote.callCount, 2)
    }
}
