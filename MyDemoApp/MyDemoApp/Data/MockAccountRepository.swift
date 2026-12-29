//
//  MockAccountRepository.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import Foundation

protocol AccountRepository {
    func accounts() -> [Account]
}

struct MockAccountRepository: AccountRepository {
    func accounts() -> [Account] {
        [
            Account(type: .current, lastFourDigits: "1234", balance: 5250),
            Account(type: .savings, lastFourDigits: "5678", balance: 12750),
            Account(type: .creditCard, lastFourDigits: "9012", balance: 1200)
        ]
    }
}
