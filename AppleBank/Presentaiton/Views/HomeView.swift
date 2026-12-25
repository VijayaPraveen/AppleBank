//
//  HomeView.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import SwiftUI

struct HomeView: View {
    let viewModel: HomeViewModel

    var body: some View {
        NavigationStack {
            List {
                customerSection
                Section("Accounts") {
                    ForEach(viewModel.accounts) { account in
                        NavigationLink {
                            AccountDetailView(account: account)
                        } label: {
                            AccountRow(account: account)
                        }
                    }
                }
            }
            .navigationTitle("Home")
            .refreshable { await viewModel.refresh() }
            .task { await viewModel.load() }
        }
    }

    @ViewBuilder
    private var customerSection: some View {
        Section {
            switch viewModel.state {
            case .idle, .loading:
                HStack(spacing: 12) {
                    ProgressView()
                    Text("Loading your details…")
                }
                .accessibilityElement(children: .combine)
            case .loaded(let customer):
                VStack(alignment: .leading, spacing: 4) {
                    Text(viewModel.welcomeText ?? "").font(.headline)
                    Text("@\(customer.username)")
                    Text(customer.email).foregroundStyle(.secondary)
                }
                .accessibilityElement(children: .combine)
            case .failed(let message):
                VStack(alignment: .leading, spacing: 8) {
                    Label("Something went wrong", systemImage: "exclamationmark.triangle")
                        .foregroundStyle(.red)
                    Text(message).font(.footnote)
                    Button("Retry") { Task { await viewModel.refresh() } }
                        .buttonStyle(.bordered)
                }
            }
        }
    }
}

struct AccountRow: View {
    let account: AccountItem

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(account.title).font(.headline)
                Text(account.maskedNumber).font(.subheadline).foregroundStyle(.secondary)
            }
            Spacer()
            Text(account.balance).font(.headline.monospacedDigit())
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(account.accessibilityLabel)
    }
}

struct AccountDetailView: View {
    let account: AccountItem

    var body: some View {
        List {
            LabeledContent("Type", value: account.title)
            LabeledContent("Account number", value: account.maskedNumber)
            LabeledContent("Available balance", value: account.balance)
        }
        .navigationTitle(account.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
