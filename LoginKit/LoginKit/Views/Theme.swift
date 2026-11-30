//
//  Theme.swift
//  LoginKit
//
//  Created by Andres de la Cruz on 11/8/26.
//

import SwiftUI

/// Visual constants and styles shared by every view. Changing them never affects the tests.
enum Theme {
    static let accent = Color.accentColor
    static let cornerRadius: CGFloat = 16

    /// Palette for the backgrounds (cyan → blue → indigo).
    static let meshColors: [Color] = [
        Color(red: 0.35, green: 0.78, blue: 1.00), Color(red: 0.20, green: 0.60, blue: 1.00), Color(red: 0.42, green: 0.45, blue: 1.00),
        Color(red: 0.18, green: 0.55, blue: 1.00), Color(red: 0.05, green: 0.45, blue: 0.98), Color(red: 0.30, green: 0.36, blue: 0.95),
        Color(red: 0.10, green: 0.40, blue: 0.90), Color(red: 0.12, green: 0.30, blue: 0.85), Color(red: 0.28, green: 0.25, blue: 0.80)
    ]
}

extension View {
    /// Filled, rounded style for the login text fields.
    func loginFieldStyle() -> some View {
        self
            .padding(.horizontal, 16)
            .frame(height: 52)
            .background(.thinMaterial, in: .rect(cornerRadius: Theme.cornerRadius))
            .overlay {
                RoundedRectangle(cornerRadius: Theme.cornerRadius)
                    .strokeBorder(.white.opacity(0.35), lineWidth: 1)
            }
    }
}

/// Static 3×3 mesh gradient. It never animates, so UI tests never wait on it.
struct MeshBackground: View {
    let colors: [Color]

    var body: some View {
        MeshGradient(
            width: 3,
            height: 3,
            points: [
                .init(0, 0), .init(0.5, 0), .init(1, 0),
                .init(0, 0.5), .init(0.62, 0.42), .init(1, 0.5),
                .init(0, 1), .init(0.5, 1), .init(1, 1)
            ],
            colors: colors
        )
    }
}

/// Mesh gradient at the top that fades into the system background.
struct BackgroundGradient: View {
    var body: some View {
        MeshBackground(colors: Theme.meshColors)
            .opacity(0.55)
            .mask {
                LinearGradient(colors: [.black, .black.opacity(0.4), .clear], startPoint: .top, endPoint: .bottom)
            }
            .background(Color(.systemBackground))
            .ignoresSafeArea()
    }
}

/// Circle with the user's initials over the mesh gradient.
struct AvatarView: View {
    let name: String

    private var initials: String {
        name.split(separator: " ")
            .prefix(2)
            .compactMap { $0.first.map(String.init) }
            .joined()
            .uppercased()
    }

    var body: some View {
        Text(initials)
            .font(.system(size: 34, weight: .bold, design: .rounded))
            .foregroundStyle(.white)
            .frame(width: 92, height: 92)
            .background { MeshBackground(colors: Theme.meshColors).clipShape(.circle) }
            .overlay(Circle().strokeBorder(.white.opacity(0.6), lineWidth: 3))
            .shadow(color: Theme.accent.opacity(0.35), radius: 14, y: 8)
            .accessibilityHidden(true)
    }
}
