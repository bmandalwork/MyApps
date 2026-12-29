//
//  AppButton.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import SwiftUI

public struct AppButton: View {
    public enum Kind { case primary, secondary, destructive, link }

    private let title: String
    private let icon: String?
    private let kind: Kind
    private let font: Font
    private let theme: AppTheme
    private let action: () -> Void

    public init(_ title: String, icon: String? = nil, kind: Kind = .primary,
                font: Font = .body.weight(.semibold), theme: AppTheme = .standard,
                action: @escaping () -> Void) {
        self.title = title
        self.icon = icon
        self.kind = kind
        self.font = font
        self.theme = theme
        self.action = action
    }

    @Environment(\.isEnabled) private var isEnabled

    public var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                if let icon { AppImage(.system(icon), color: nil, theme: theme) }
                Text(title).underline(kind == .link)
            }
            .font(font)
            .foregroundStyle(foreground)
            .frame(maxWidth: kind == .primary ? .infinity : nil)
            .padding(.vertical, kind == .primary ? 14 : 8)
            .padding(.horizontal, 12)
            .background(background, in: RoundedRectangle(cornerRadius: theme.cornerRadius))
        }
        // Keeps the tap area to the button itself when used inside a List row.
        .buttonStyle(.borderless)
        .opacity(isEnabled ? 1 : 0.4)
    }

    private var foreground: Color {
        switch kind {
        case .primary: return theme.onAccent
        case .secondary, .link: return theme.accent
        case .destructive: return theme.error
        }
    }

    private var background: Color {
        switch kind {
        case .primary: return theme.accent
        case .link: return .clear
        case .secondary, .destructive: return foreground.opacity(0.12)
        }
    }
}

