//
//  AppTheme.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import SwiftUI

/// Single source for colours and spacing. System colours keep dark mode working.
public struct AppTheme {
    public var textPrimary = Color.primary
    public var textSecondary = Color.secondary
    public var accent = Color.indigo
    public var onAccent = Color.white
    public var error = Color.red
    public var background = Color(uiColor: .systemBackground)
    public var fieldBackground = Color(uiColor: .secondarySystemBackground)
    public var cornerRadius: CGFloat = 10
    public var spacing: CGFloat = 16

    public init() {}
    public static let standard = AppTheme()
}

