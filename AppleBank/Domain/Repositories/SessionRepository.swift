//
//  SessionRepository.swift
//  AppleBank
//
//  Created by Vijaya Durga on 24/12/26.
//

import Foundation

protocol SessionRepository {
    var isSessionActive: Bool { get }
    func saveSession()
    func clearSession()
}
