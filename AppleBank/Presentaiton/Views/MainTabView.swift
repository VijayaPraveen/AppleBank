//
//  MainTabView.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import SwiftUI

struct MainTabView: View {
    @State var viewModel: MainTabViewModel

    var body: some View {
        TabView(selection: $viewModel.selection) {
            HomeView(viewModel: viewModel.home)
                .tabItem { Label("Home", systemImage: "house") }
                .tag(MainTabViewModel.Tab.home)

            PlaceholderView(title: "Payments", systemImage: "arrow.left.arrow.right.circle")
                .tabItem { Label("Payments", systemImage: "arrow.left.arrow.right") }
                .tag(MainTabViewModel.Tab.payments)

            PlaceholderView(title: "Cards", systemImage: "creditcard")
                .tabItem { Label("Cards", systemImage: "creditcard") }
                .tag(MainTabViewModel.Tab.cards)

            ProfileView(viewModel: viewModel.profile)
                .tabItem { Label("Profile", systemImage: "person") }
                .tag(MainTabViewModel.Tab.profile)
        }
    }
}

struct PlaceholderView: View {
    let title: String
    let systemImage: String

    var body: some View {
        NavigationStack {
            ContentUnavailableView(title, systemImage: systemImage, description: Text("Coming soon."))
                .navigationTitle(title)
        }
    }
}
