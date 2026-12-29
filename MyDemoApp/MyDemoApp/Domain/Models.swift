//
//  Models.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//
import Foundation

struct Customer: Equatable, Decodable {
    let name: String
    let username: String
    let email: String
}

enum AccountType {
    case current, savings, creditCard
}

struct Account: Identifiable {
    let type: AccountType
    let lastFourDigits: String
    let balance: Decimal

    var id: String { lastFourDigits }
    var maskedNumber: String { "**** \(lastFourDigits)" }
}

