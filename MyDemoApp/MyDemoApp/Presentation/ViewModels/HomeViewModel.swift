//
//  HomeViewModel.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import Observation

@MainActor
@Observable
final class HomeViewModel {
    
    enum PageState: Equatable {
        case idle, loading
        case loaded(Customer)
        case failed(String)
    }
    
    private(set) var pageState = PageState.idle
    private(set) var refreshFailed = false
    private(set) var revealedAccountIDs: Set<String> = []
    let accounts: [Account]
    
    private let repository: CustomerRepository
    
    init(repository: CustomerRepository, accountRepository: AccountRepository) {
        self.repository = repository
        self.accounts = accountRepository.accounts()
    }
    
    /// Balances are masked until the user asks to see them.
    func toggleBalance(for account: Account) {
        revealedAccountIDs.formSymmetricDifference([account.id])
    }
    
    /// Safe to call every time the screen appears, it only fetches once.
    func loadIfNeeded() async {
        guard pageState == .idle else { return }
        await load()
    }
    
    /// Used by retry and pull to refresh.
    func load() async {
        guard pageState != .loading else { return }
        let previous = pageState
        refreshFailed = false
        // Don't replace existing content with a spinner while refreshing.
        if case .loaded = previous {} else { pageState = .loading }

        do {
            pageState = .loaded(try await repository.fetchCustomer())
        } catch {
            if case .loaded = previous {
                refreshFailed = true
            } else {
                pageState = .failed(Strings.loadFailed)
            }
        }
    }
}
