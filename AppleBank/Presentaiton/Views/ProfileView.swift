//
//  ProfileView.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import SwiftUI

struct ProfileView: View {
    let viewModel: ProfileViewModel

    var body: some View {
        NavigationStack {
            List {
                Section("Customer") {
                    switch viewModel.state {
                    case .idle, .loading:
                        ProgressView("Loading…")
                    case .loaded(let customer):
                        LabeledContent("Name", value: customer.name)
                        LabeledContent("Username", value: customer.username)
                        LabeledContent("Email", value: customer.email)
                    case .failed(let message):
                        Text(message).foregroundStyle(.red)
                        Button("Retry") { Task { await viewModel.refresh() } }
                    }
                }
                Section {
                    Button("Log out", role: .destructive, action: viewModel.logout)
                        .accessibilityIdentifier("logoutButton")
                }
            }
            .navigationTitle("Profile")
            .refreshable { await viewModel.refresh() }
            .task { await viewModel.load() }
        }
    }
}
