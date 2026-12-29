//
//  HomeView.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import SwiftUI

struct HomeView: View {
    let viewModel: HomeViewModel

    var body: some View {
        List {
            Section {
                CustomerStateView(viewModel: viewModel) { customer in
                    VStack(alignment: .leading, spacing: 4) {
                        AppText(String(format: Strings.welcomeFormat, customer.name), font: .title3.bold())
                        AppText("@\(customer.username)")
                        AppText(customer.email.maskedEmail, color: \.textSecondary)
                    }
                }
                if viewModel.refreshFailed {
                    AppText(Strings.refreshFailed, font: .footnote, color: \.error)
                }
            }
            Section(Strings.accounts) {
                ForEach(viewModel.accounts) { account in
                    AccountRow(account: account,
                               isRevealed: viewModel.revealedAccountIDs.contains(account.id)) {
                        viewModel.toggleBalance(for: account)
                    }
                }
            }
        }
        .refreshable { await viewModel.load() }
    }
}

private struct AccountRow: View {
    let account: Account
    let isRevealed: Bool
    let onToggle: () -> Void

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                AppText(title, font: .headline)
                AppText(account.maskedNumber, font: .subheadline, color: \.textSecondary)
            }
            Spacer()
            AppButton(isRevealed ? balance : Strings.showBalance,
                      icon: isRevealed ? AppConstants.Icon.hideBalance : AppConstants.Icon.showBalance,
                      kind: .secondary,
                      action: onToggle)
                .monospacedDigit()
                .accessibilityHint(isRevealed ? Strings.hideBalanceHint : Strings.showBalanceHint)
        }
    }

    private var balance: String {
        account.balance.formatted(.currency(code: AppConstants.Currency.code)
            .locale(Locale(identifier: AppConstants.Currency.locale)))
    }

    private var title: String {
        switch account.type {
        case .current: return Strings.currentAccount
        case .savings: return Strings.savingsAccount
        case .creditCard: return Strings.creditCard
        }
    }
}

/// Loading, error and success handling shared by Home and Profile.
struct CustomerStateView<Content: View>: View {
    let viewModel: HomeViewModel
    @ViewBuilder let content: (Customer) -> Content

    var body: some View {
        switch viewModel.pageState {
        case .idle, .loading:
            ProgressView(Strings.loading).frame(maxWidth: .infinity)
        case .loaded(let customer):
            content(customer)
        case .failed(let message):
            VStack(alignment: .leading, spacing: 8) {
                AppText(message)
                AppButton(Strings.retry, kind: .secondary) { Task { await viewModel.load() } }
            }
        }
    }
}

