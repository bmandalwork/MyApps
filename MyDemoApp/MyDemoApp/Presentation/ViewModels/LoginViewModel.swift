//
//  LoginViewModel.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class LoginViewModel {
    var username = ""
    var password = ""
    private(set) var errorMessage: String?

    private var didLogin = false

    var canLogin: Bool {
        !username.trimmingCharacters(in: .whitespaces).isEmpty && !password.isEmpty && !didLogin
    }

    private let validate: ValidateLoginUseCase
    private let onSuccess: () -> Void

    init(validate: ValidateLoginUseCase, onSuccess: @escaping () -> Void) {
        self.validate = validate
        self.onSuccess = onSuccess
    }

    func login() {
        // Ignores a quick second tap, and the return key while fields are empty.
        guard canLogin else { return }
        do {
            try validate.execute(username: username, password: password)
            errorMessage = nil
            didLogin = true
            onSuccess()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

