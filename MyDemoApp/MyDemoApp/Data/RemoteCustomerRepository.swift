//
//  RemoteCustomerRepository.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import Foundation

protocol CustomerRepository {
    func fetchCustomer() async throws -> Customer
}

struct RemoteCustomerRepository: CustomerRepository {
    let network: NetworkService

    func fetchCustomer() async throws -> Customer {
        let users: [Customer] = try await network.send(Endpoint(path: AppConstants.API.users))
        // The first user is treated as the signed-in customer.
        guard let user = users.first else { throw URLError(.zeroByteResource) }
        return user
    }
}
