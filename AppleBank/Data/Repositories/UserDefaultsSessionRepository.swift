//
//  UserDefaultsSessionRepository.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation

/// Persists only a boolean mock-session flag.
struct UserDefaultsSessionRepository: SessionRepository {
    static let key = "mockSessionActive"
    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) { self.defaults = defaults }

    var isSessionActive: Bool { defaults.bool(forKey: Self.key) }
    func saveSession() { defaults.set(true, forKey: Self.key) }
    func clearSession() { defaults.removeObject(forKey: Self.key) }
}
