//
//  AppSecureField.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import SwiftUI

public struct AppSecureField: View {
    private let placeholder: String
    @Binding private var text: String
    private let showLabel: String
    private let hideLabel: String
    private let font: Font
    private let theme: AppTheme
    @State private var isRevealed = false

    public init(_ placeholder: String, text: Binding<String>, showLabel: String, hideLabel: String,
                font: Font = .body, theme: AppTheme = .standard) {
        self.placeholder = placeholder
        _text = text
        self.showLabel = showLabel
        self.hideLabel = hideLabel
        self.font = font
        self.theme = theme
    }

    public var body: some View {
        HStack {
            Group {
                if isRevealed {
                    TextField(placeholder, text: $text)
                } else {
                    SecureField(placeholder, text: $text)
                }
            }
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()

            Button { isRevealed.toggle() } label: {
                AppImage(.system(isRevealed ? "eye.slash" : "eye"),
                         color: \.textSecondary, theme: theme)
            }
            .accessibilityLabel(isRevealed ? hideLabel : showLabel)
        }
        .modifier(FieldStyle(font: font, theme: theme))
    }
}

