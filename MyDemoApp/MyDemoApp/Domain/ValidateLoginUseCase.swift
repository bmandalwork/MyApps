//
//  ValidateLoginUseCase.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import Foundation

enum LoginError: Error, Equatable {
    case emptyUsername, emptyPassword, invalidCredentials
}

struct ValidateLoginUseCase {
    let username: String
    let password: String

    func execute(username enteredName: String, password enteredPassword: String) throws {
        let name = enteredName.trimmingCharacters(in: .whitespaces)
        if name.isEmpty { throw LoginError.emptyUsername }
        if enteredPassword.isEmpty { throw LoginError.emptyPassword }
        // There is no real authentication in this assignment.
        guard name == username, enteredPassword == password else {
            throw LoginError.invalidCredentials
        }
    }
}
