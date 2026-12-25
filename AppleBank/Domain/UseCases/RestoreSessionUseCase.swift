//
//  RestoreSessionUseCase.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation

protocol RestoreSessionUseCase {
    func execute() -> Bool
}

struct DefaultRestoreSessionUseCase: RestoreSessionUseCase {
    private let session: SessionRepository

    init(session: SessionRepository) { self.session = session }

    func execute() -> Bool { session.isSessionActive }
}
