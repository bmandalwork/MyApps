//
//  LoginValidationTests.swift
//  MyDemoAppTests
//
//  Created by Binod Mandal on 29/12/26.
//

import XCTest
@testable import MyDemoApp

final class LoginValidationTests: XCTestCase {
    private let validate = ValidateLoginUseCase(username: "testuser", password: "Password123")

    func testValidCredentialsSucceed() {
        XCTAssertNoThrow(try validate.execute(username: "testuser", password: "Password123"))
    }

    func testWrongPasswordReturnsError() {
        XCTAssertThrowsError(try validate.execute(username: "testuser", password: "nope")) {
            XCTAssertEqual($0 as? LoginError, .invalidCredentials)
        }
    }
}
