//
//  RootView.swift
//  AppleBank
//
//  Created by Vijaya Durga on 24/12/26.
//


import SwiftUI

struct RootView: View {
    let container: AppContainer

    var body: some View {
        let app = container.appViewModel
        ZStack {
            switch app.phase {
            case .launching:
                SplashView()
            case .loggedOut:
                LoginView(viewModel: container.makeLoginViewModel(), onSuccess: app.didLogin)
                    .transition(.opacity)
            case .loggedIn:
                MainTabView(viewModel: container.makeMainTabViewModel())
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: app.phase)
        .task { app.start() }
    }
}

/// Mirrors the static launch screen so the hand-off is seamless.
struct SplashView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "building.columns.fill")
                .font(.system(size: 80))
                .foregroundStyle(.tint)
            Text("AppleBank")
                .font(.largeTitle.bold())
        }
        .accessibilityElement(children: .combine)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}


