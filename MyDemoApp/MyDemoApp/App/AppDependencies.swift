//
//  AppDependencies.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import Foundation

// Holds only the configuration. Each flow asks for its objects when it starts,
/// and they are released together with that flow.
struct AppDependencies {
    var configuration = AppConfiguration.load()

    func makeLoginDependencies() -> LoginDependencies {
        LoginDependencies(
            environment: configuration.environment,
            validateLogin: ValidateLoginUseCase(username: configuration.mockUsername,
                                                password: configuration.mockPassword))
    }

    func makeHomeDependencies() -> HomeDependencies {
        HomeDependencies(
            customerRepository: RemoteCustomerRepository(network: makeNetworkService()),
            accountRepository: MockAccountRepository())
    }

    private func makeNetworkService() -> NetworkService {
        URLSessionNetworkService(baseURL: configuration.baseURL)
    }
}

struct LoginDependencies {
    let environment: AppEnvironment
    let validateLogin: ValidateLoginUseCase
}

struct HomeDependencies {
    let customerRepository: CustomerRepository
    let accountRepository: AccountRepository
}
