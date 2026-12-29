//
//  AppTextField.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import SwiftUI

public struct AppTextField: View {
    private let placeholder: String
    @Binding private var text: String
    private let font: Font
    private let theme: AppTheme

    public init(_ placeholder: String, text: Binding<String>,
                font: Font = .body, theme: AppTheme = .standard) {
        self.placeholder = placeholder
        _text = text
        self.font = font
        self.theme = theme
    }

    public var body: some View {
        TextField(placeholder, text: $text)
            .modifier(FieldStyle(font: font, theme: theme))
    }
}

struct FieldStyle: ViewModifier {
    let font: Font
    let theme: AppTheme

    func body(content: Content) -> some View {
        content
            .font(font)
            .foregroundStyle(theme.textPrimary)
            .padding(12)
            .background(theme.fieldBackground, in: RoundedRectangle(cornerRadius: theme.cornerRadius))
    }
}

