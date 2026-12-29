//
//  ProfileView.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import SwiftUI

struct ProfileView: View {
    let viewModel: HomeViewModel
    var environment = AppEnvironment.current
    let onLogout: () -> Void
    var appVersion = AppVersion()

    var body: some View {
        VStack {
            List {
                CustomerStateView(viewModel: viewModel) { customer in
                    row(Strings.name, customer.name)
                    row(Strings.username, customer.username)
                    row(Strings.email, customer.email.maskedEmail)
                }
                AppButton(Strings.logout, kind: .destructive, action: onLogout)
            }
            Spacer()
            if environment != .production {
                AppText(environment.rawValue.uppercased(), font: .caption, color: \.textSecondary)
            }
            AppText(appVersion.displayVersion, font: .caption, color: \.textSecondary)
        }
    }

    private func row(_ label: String, _ value: String) -> some View {
        LabeledContent {
            AppText(value, color: \.textSecondary)
        } label: {
            AppText(label)
        }
    }
}

