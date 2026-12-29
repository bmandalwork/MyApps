//
//  AppCoordinatorTests.swift
//  MyDemoAppTests
//
//  Created by Binod Mandal on 29/12/26.
//

import XCTest
@testable import MyDemoApp

@MainActor
final class AppCoordinatorTests: XCTestCase {
    func testStartShowsLogin() {
        let window = UIWindow()
        let coordinator = AppCoordinator(window: window, dependencies: AppDependencies())

        coordinator.start()

        XCTAssertTrue(window.rootViewController is LoginViewController)
    }
}
