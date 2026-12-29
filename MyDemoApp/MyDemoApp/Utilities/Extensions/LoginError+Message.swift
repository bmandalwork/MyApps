//
//  LoginError+Message.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import Foundation

extension LoginError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .emptyUsername: return Strings.emptyUsername
        case .emptyPassword: return Strings.emptyPassword
        case .invalidCredentials: return Strings.invalidCredentials
        }
    }
}
