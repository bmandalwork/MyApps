//
//  AppImage.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import SwiftUI

public struct AppImage: View {
    public enum Source {
        case system(String)
        case asset(String)
    }

    private let source: Source
    private let font: Font?
    private let color: KeyPath<AppTheme, Color>?
    private let theme: AppTheme
    private let label: String?

    /// - Parameters:
    ///   - font: sizes SF Symbols. nil inherits from the parent.
    ///   - color: nil inherits from the parent, for example inside a button.
    ///   - label: VoiceOver text. nil marks the image as decorative.
    public init(_ source: Source, font: Font? = nil,
                color: KeyPath<AppTheme, Color>? = \.textPrimary,
                theme: AppTheme = .standard, label: String? = nil) {
        self.source = source
        self.font = font
        self.color = color
        self.theme = theme
        self.label = label
    }

    public var body: some View {
        image
            .transformEnvironment(\.font) { current in
                if let font { current = font }
            }
            .foregroundStyle(style)
            .accessibilityLabel(label ?? "")
            .accessibilityHidden(label == nil)
    }

    @ViewBuilder private var image: some View {
        switch source {
        case .system(let name):
            Image(systemName: name)
        case .asset(let name):
            // Asset images scale to whatever frame the caller gives.
            Image(name).resizable().scaledToFit()
        }
    }

    private var style: AnyShapeStyle {
        guard let color else { return AnyShapeStyle(ForegroundStyle()) }
        return AnyShapeStyle(theme[keyPath: color])
    }
}

