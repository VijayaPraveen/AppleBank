//
//  LoginVIew.swift
//  AppleBank
//
//  Created by Vijaya Durga on 24/12/26.
//

import SwiftUI

struct LoginView: View {
    @State var viewModel: LoginViewModel
    let onSuccess: () -> Void
    @FocusState private var focus: Field?

    private enum Field { case username, password }

    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            Image(systemName: "building.columns.fill")
                .font(.system(size: 56))
                .foregroundStyle(.tint)
                .accessibilityHidden(true)
            Text("Sign in to AppleBank")
                .font(.title2.bold())

            VStack(spacing: 12) {
                TextField("Username", text: $viewModel.username)
                    .textContentType(.username)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .submitLabel(.next)
                    .focused($focus, equals: .username)
                    .onSubmit { focus = .password }
                    .padding()
                    .background(.quaternary, in: RoundedRectangle(cornerRadius: 10))
                    .accessibilityIdentifier("usernameField")

                SecureField("Password", text: $viewModel.password)
                    .textContentType(.password)
                    .submitLabel(.go)
                    .focused($focus, equals: .password)
                    .onSubmit { submit() }
                    .padding()
                    .background(.quaternary, in: RoundedRectangle(cornerRadius: 10))
                    .accessibilityIdentifier("passwordField")
            }

            if let message = viewModel.errorMessage {
                Text(message)
                    .font(.footnote)
                    .foregroundStyle(.red)
                    .multilineTextAlignment(.center)
                    .accessibilityIdentifier("loginError")
            }

            Button(action: submit) {
                Group {
                    if viewModel.isLoading {
                        ProgressView()
                    } else {
                        Text("Login").bold()
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6)
            }
            .buttonStyle(.borderedProminent)
            .disabled(viewModel.isLoading)
            .accessibilityIdentifier("loginButton")

            Text("Demo credentials: testuser / Password123")
                .font(.caption)
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding(24)
        .frame(maxWidth: 500)
        .frame(maxWidth: .infinity)
    }

    private func submit() {
        focus = nil
        Task {
            if await viewModel.login() { onSuccess() }
        }
    }
}
