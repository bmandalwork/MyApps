//
//  HomeViewModelTests.swift
//  MyDemoAppTests
//
//  Created by Binod Mandal on 29/12/26.
//

import XCTest
@testable import MyDemoApp

@MainActor
final class HomeViewModelTests: XCTestCase {
    private let customer = Customer(name: "Test User", username: "test", email: "test@example.com")

    func testSuccessLoadsCustomerOnlyOnce() async {
        let repository = FakeRepository(result: .success(customer))
        let viewModel = HomeViewModel(repository: repository, accountRepository: MockAccountRepository())

        await viewModel.loadIfNeeded()
        await viewModel.loadIfNeeded()

        XCTAssertEqual(viewModel.pageState, .loaded(customer))
        XCTAssertEqual(repository.callCount, 1)
    }

    func testBalanceIsMaskedUntilToggled() {
        let viewModel = HomeViewModel(repository: FakeRepository(result: .success(customer)),
                                      accountRepository: MockAccountRepository())
        let account = viewModel.accounts[0]
        XCTAssertFalse(viewModel.revealedAccountIDs.contains(account.id))

        viewModel.toggleBalance(for: account)
        XCTAssertTrue(viewModel.revealedAccountIDs.contains(account.id))

        viewModel.toggleBalance(for: account)
        XCTAssertFalse(viewModel.revealedAccountIDs.contains(account.id))
    }

    func testFailureShowsError() async {
        let repository = FakeRepository(result: .failure(URLError(.notConnectedToInternet)))
        let viewModel = HomeViewModel(repository: repository, accountRepository: MockAccountRepository())

        await viewModel.load()

        guard case .failed = viewModel.pageState else {
            return XCTFail("Expected failed state, got \(viewModel.pageState)")
        }
    }
}

private final class FakeRepository: CustomerRepository {
    let result: Result<Customer, Error>
    private(set) var callCount = 0

    init(result: Result<Customer, Error>) {
        self.result = result
    }

    func fetchCustomer() async throws -> Customer {
        callCount += 1
        return try result.get()
    }
}
