//
//  DashboardView.swift
//  LoginKit
//
//  Created by Andres de la Cruz on 10/7/26.
//

import SwiftUI

struct DashboardView: View {
    let user: User
    let onLogout: () -> Void

    @State private var showActions = false

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                VStack(spacing: 14) {
                    AvatarView(name: user.name)

                    Text("Welcome, \(user.name)")
                        .font(.title2.bold())
                        .accessibilityIdentifier("welcome_label")

                    Label("Signed in", systemImage: "checkmark.seal.fill")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(.green)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(.green.opacity(0.12), in: .capsule)
                }
                .padding(.top, 28)

                VStack(spacing: 0) {
                    InfoRow(icon: "envelope.fill", color: .blue, title: "Email", value: user.email)
                    Divider().padding(.leading, 58)
                    InfoRow(icon: "person.fill", color: .indigo, title: "Name", value: user.name)
                    Divider().padding(.leading, 58)
                    InfoRow(icon: "lock.shield.fill", color: .green, title: "Session", value: "Active")
                }
                .background(.background, in: .rect(cornerRadius: Theme.cornerRadius + 6))

                Button("Log Out", role: .destructive) {
                    onLogout()
                }
                .buttonStyle(.glass)
                .controlSize(.large)
                .accessibilityIdentifier("logout_button")
                .padding(.top, 8)
                .disabled(!showActions)
                .opacity(showActions ? 1 : 0.4)
            }
            .padding(.horizontal, 24)
        }
        .background { BackgroundGradient() }
        .navigationTitle("Dashboard")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .task {
            try? await Task.sleep(for: entranceDelay)
            withAnimation(.easeOut(duration: 0.4)) {
                showActions = true
            }
        }
    }

    // Simulates a dashboard that finishes loading its actions after it appears.
    // TODO (Exercise 3): return .zero when the app is launched with "-UITesting-NoAnimations"
    private var entranceDelay: Duration {
        .milliseconds(Int.random(in: 300...1500))
    }
}

/// A read-only row with an SF Symbol in a colored square.
struct InfoRow: View {
    let icon: String
    let color: Color
    let title: String
    let value: String

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.body.weight(.semibold))
                .foregroundStyle(.white)
                .frame(width: 32, height: 32)
                .background(color.gradient, in: .rect(cornerRadius: 9))
                .accessibilityHidden(true)
            Text(title)
            Spacer()
            Text(value)
                .foregroundStyle(.secondary)
                .lineLimit(1)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
    }
}

#Preview {
    NavigationStack {
        DashboardView(user: User(email: "test@mail.com", name: "Test User"), onLogout: {})
    }
}
