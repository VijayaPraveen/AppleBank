//
//  TestDoubles.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation
@testable import AppleBank

extension Customer {
    static let sample = Customer(id: 1, name: "Leanne Graham", username: "Bret", email: "Sincere@april.biz")
}

// MARK: - Use case doubles
@MainActor
final class MockLoginUseCase: LoginUseCase {
    var error: Error?
    private(set) var receivedCredentials: (String, String)?

    func execute(username: String, password: String) async throws {
        receivedCredentials = (username, password)
        if let error { throw error }
    }
}

@MainActor
final class MockGetCustomerUseCase: GetCustomerUseCase {
    /// Results are consumed in order; the last one repeats.
    var results: [Result<Customer, Error>] = [.success(.sample)]
    private(set) var forceRefreshValues: [Bool] = []
    var callCount: Int { forceRefreshValues.count }

    func execute(forceRefresh: Bool) async throws -> Customer {
        forceRefreshValues.append(forceRefresh)
        let index = min(forceRefreshValues.count - 1, results.count - 1)
        return try results[index].get()
    }
}

@MainActor
struct MockGetAccountsUseCase: GetAccountsUseCase {
    var accounts: [Account] = [
        Account(type: .current, maskedNumber: "**** 1234", balance: 5250),
        Account(type: .savings, maskedNumber: "**** 5678", balance: 12750)
    ]
    func execute() -> [Account] { accounts }
}

@MainActor
final class MockRestoreSessionUseCase: RestoreSessionUseCase {
    var isActive = false
    func execute() -> Bool { isActive }
}

@MainActor
final class MockLogoutUseCase: LogoutUseCase {
    private(set) var callCount = 0
    func execute() async { callCount += 1 }
}

// MARK: - Repository / data doubles
@MainActor
final class MockSessionRepository: SessionRepository {
    var isSessionActive = false
    private(set) var saveCount = 0
    private(set) var clearCount = 0
    func saveSession() { saveCount += 1; isSessionActive = true }
    func clearSession() { clearCount += 1; isSessionActive = false }
}

final class MockCustomerRepository: CustomerRepository {
    private(set) var clearCount = 0
    func fetchCustomer(forceRefresh: Bool) async throws -> Customer { .sample }
    func clearCache() async { clearCount += 1 }
}

final class MockRemoteDataSource: CustomerRemoteDataSource {
    var result: Result<[CustomerDTO], Error> = .success([CustomerDTO(id: 1, name: "Leanne Graham", username: "Bret", email: "Sincere@april.biz")])
    private(set) var callCount = 0

    func fetchUsers() async throws -> [CustomerDTO] {
        callCount += 1
        try await Task.sleep(nanoseconds: 10_000_000)
        return try result.get()
    }
}

struct StubHTTPClient: HTTPClient {
    var result: Result<(Data, Int), Error>

    func load(_ request: URLRequest) async throws -> (Data, URLResponse) {
        let (data, status) = try result.get()
        let response = HTTPURLResponse(url: request.url!, statusCode: status, httpVersion: nil, headerFields: nil)!
        return (data, response)
    }
}
