//
//  LoginView.swift
//  LoginKit
//
//  Created by Andres de la Cruz on 10/7/26.
//

import SwiftUI

struct LoginView: View {
    @StateObject private var viewModel: LoginViewModel
    // TODO (Exercise 8): add a @State to show / hide the password

    init(authService: AuthServiceProtocol = AuthService()) {
        _viewModel = StateObject(wrappedValue: LoginViewModel(authService: authService))
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 28) {
                    header

                    VStack(spacing: 12) {
                        TextField("Email", text: $viewModel.email)
                            .loginFieldStyle()
                            .keyboardType(.emailAddress)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .accessibilityIdentifier("email_field")

                        // TODO (Exercise 8): switch between SecureField and TextField,
                        // plus an eye button with id "toggle_password_visibility"
                        SecureField("Password", text: $viewModel.password)
                            .loginFieldStyle()
                            .accessibilityIdentifier("password_field")

                        Toggle("Remember Me", isOn: $viewModel.rememberMe)
                            .padding(.horizontal, 4)
                            .accessibilityIdentifier("remember_me_toggle")
                    }

                    if let errorMessage = viewModel.errorMessage {
                        HStack(spacing: 8) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .accessibilityHidden(true)
                            Text(errorMessage)
                                .accessibilityIdentifier("error_label")
                        }
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(14)
                        .background(.red.opacity(0.1), in: .rect(cornerRadius: Theme.cornerRadius))
                    }

                    Button {
                        Task { await viewModel.login() }
                    } label: {
                        if viewModel.isLoading {
                            ProgressView()
                                .accessibilityIdentifier("loading_indicator")
                                .frame(maxWidth: .infinity)
                        } else {
                            Text("Log In")
                                .frame(maxWidth: .infinity)
                        }
                    }
                    .buttonStyle(.glassProminent)
                    .controlSize(.large)
                    .accessibilityIdentifier("login_button")
                    // TODO (Exercise 7): also disable while email or password is empty
                    // TODO (Exercise 10): also disable when the user is locked out
                    .disabled(viewModel.isLoading)
                }
                .padding(.horizontal, 24)
                .padding(.top, 48)
                .padding(.bottom, 24)
            }
            .scrollBounceBehavior(.basedOnSize)
            .background { BackgroundGradient() }
            .navigationDestination(item: $viewModel.loggedInUser) { user in
                DashboardView(user: user, onLogout: { viewModel.logout() })
            }
        }
        .tint(Theme.accent)
        .fontDesign(.rounded)
    }

    private var header: some View {
        VStack(spacing: 14) {
            Image("AppLogo")
                .resizable()
                .frame(width: 80, height: 80)
                .clipShape(.rect(cornerRadius: 18, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous).strokeBorder(.white.opacity(0.5), lineWidth: 1))
                .shadow(color: Theme.accent.opacity(0.35), radius: 12, y: 6)
                .accessibilityHidden(true)

            VStack(spacing: 4) {
                Text("LoginKit")
                    .font(.largeTitle.bold())
                Text("Sign in to continue")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    LoginView()
}
