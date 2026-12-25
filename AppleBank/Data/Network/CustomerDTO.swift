//
//  CustomerDTO.swift
//  AppleBank
//
//  Created by Vijaya Durga on 24/12/26.
//


import Foundation

/// Transport model for one element of the JSONPlaceholder `/users` response.
struct CustomerDTO: Decodable, Equatable {
    let id: Int
    let name: String
    let username: String
    let email: String

    nonisolated func toDomain() -> Customer {
        Customer(id: id, name: name, username: username, email: email)
    }
}
