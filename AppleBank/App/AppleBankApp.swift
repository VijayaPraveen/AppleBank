//
//  AppleBankApp.swift
//  AppleBank
//
//  Created by Vijaya Durga on 24/12/26.
//

import SwiftUI

@main
struct AppleBankApp: App {
    @State private var container = AppContainer()

    var body: some Scene {
        WindowGroup {
            RootView(container: container)
        }
    }
}
