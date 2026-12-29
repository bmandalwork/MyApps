//
//  LoginView.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import SwiftUI

struct LoginView: View {
    @Bindable var viewModel: LoginViewModel
    var theme = AppTheme.standard
    @State private var showsForgotPassword = false

    init(viewModel: LoginViewModel, theme: AppTheme = .standard) {
        self.viewModel = viewModel
        self.theme = theme
    }

    var body: some View {
        VStack(spacing: theme.spacing) {
            AppImage(.system(AppConstants.Icon.logo), font: .system(size: 56), theme: theme)
            AppText(Strings.appName, font: .largeTitle.bold())
            
            AppTextField(Strings.username, text: $viewModel.username)
                .textContentType(.username)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
            AppSecureField(Strings.password, text: $viewModel.password,
                           showLabel: Strings.showPassword, hideLabel: Strings.hidePassword)
                .textContentType(.password)
                .onSubmit(viewModel.login)

            if let message = viewModel.errorMessage {
                AppText(message, font: .footnote, color: \.error)
            }
            AppButton(Strings.login, action: viewModel.login)
                .disabled(!viewModel.canLogin)
            AppButton(Strings.forgotPassword, kind: .link, font: .footnote) {
                showsForgotPassword = true
            }
        }
        .padding(24)
        .alert(Strings.comingSoonAlert, isPresented: $showsForgotPassword) {
            Button(Strings.ok, role: .cancel) {}
        }
    }
}

