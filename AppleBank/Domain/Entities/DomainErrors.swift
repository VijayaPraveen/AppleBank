//
//  DomainErrors.swift
//  AppleBank
//
//  Created by Vijaya Durga on 24/12/26.
//

import Foundation

enum LoginError: LocalizedError, Equatable {
    case emptyUsername
    case emptyPassword
    case invalidCredentials

    var errorDescription: String? {
        switch self {
        case .emptyUsername: return "Please enter your username."
        case .emptyPassword: return "Please enter your password."
        case .invalidCredentials: return "Incorrect username or password."
        }
    }
}

enum CustomerError: LocalizedError, Equatable {
    case invalidResponse
    case noCustomers
    case network(String)

    var errorDescription: String? {
        switch self {
        case .invalidResponse: return "The server returned an unexpected response."
        case .noCustomers: return "No customer information was found."
        case .network(let message): return "Unable to load customer information. \(message)"
        }
    }
}
