//
//  MainTabViewModel.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation
import Observation

/// Owns tab selection and the per-tab view models, created once so tab switches keep their state.
@MainActor
@Observable
final class MainTabViewModel {
    enum Tab: Hashable { case home, payments, cards, profile }

    var selection: Tab = .home
    let home: HomeViewModel
    let profile: ProfileViewModel

    init(home: HomeViewModel, profile: ProfileViewModel) {
        self.home = home
        self.profile = profile
    }
}
