//
//  UserAPIClientTests.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import XCTest
@testable import AppleBank

@MainActor
final class UsersAPIClientTests: XCTestCase {
    private let json = """
    [
      {"id":1,"name":"Leanne Graham","username":"Bret","email":"Sincere@april.biz","phone":"1-770"},
      {"id":2,"name":"Ervin Howell","username":"Antonette","email":"Shanna@melissa.tv"}
    ]
    """.data(using: .utf8)!

    func testDecodesUsersIgnoringUnknownFields() async throws {
        let client = UsersAPIClient(client: StubHTTPClient(result: .success((json, 200))))
        let users = try await client.fetchUsers()
        XCTAssertEqual(users.count, 2)
        XCTAssertEqual(users.first?.toDomain(), .sample)
    }

    func testNon2xxThrowsInvalidResponse() async {
        let client = UsersAPIClient(client: StubHTTPClient(result: .success((Data(), 500))))
        do {
            _ = try await client.fetchUsers()
            XCTFail("Expected error")
        } catch {
            XCTAssertEqual(error as? CustomerError, .invalidResponse)
        }
    }

    func testMalformedJSONThrowsInvalidResponse() async {
        let client = UsersAPIClient(client: StubHTTPClient(result: .success((Data("{}".utf8), 200))))
        do {
            _ = try await client.fetchUsers()
            XCTFail("Expected error")
        } catch {
            XCTAssertEqual(error as? CustomerError, .invalidResponse)
        }
    }

    func testTransportErrorIsWrappedAsNetworkError() async {
        let client = UsersAPIClient(client: StubHTTPClient(result: .failure(URLError(.notConnectedToInternet))))
        do {
            _ = try await client.fetchUsers()
            XCTFail("Expected error")
        } catch {
            guard case .network = error as? CustomerError else { return XCTFail("Wrong error: \(error)") }
        }
    }
}
