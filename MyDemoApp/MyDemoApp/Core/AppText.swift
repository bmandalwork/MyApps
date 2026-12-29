//
//  AppText.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import SwiftUI

public struct AppText: View {
    private let text: String
    private let font: Font
    private let color: KeyPath<AppTheme, Color>
    private let theme: AppTheme

    public init(_ text: String, font: Font = .body,
                color: KeyPath<AppTheme, Color> = \.textPrimary, theme: AppTheme = .standard) {
        self.text = text
        self.font = font
        self.color = color
        self.theme = theme
    }

    public var body: some View {
        Text(text).font(font).foregroundStyle(theme[keyPath: color])
    }
}

