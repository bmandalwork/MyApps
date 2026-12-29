//
//  AppEnvironment.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import Foundation

enum AppEnvironment: String {
    case development, staging, production

    static var current: AppEnvironment { AppConfiguration.load().environment }
}

struct AppConfiguration {
    let environment: AppEnvironment
    let baseURL: URL
    let mockUsername: String
    let mockPassword: String

    /// Reads the xcconfig values that are passed through Info.plist.
    static func load(from bundle: Bundle = .main) -> AppConfiguration {
        func value(_ key: String) -> String {
            guard let value = bundle.object(forInfoDictionaryKey: key) as? String, !value.isEmpty else {
                fatalError("Missing \(key). Check the xcconfig files.")
            }
            return value
        }
        guard let environment = AppEnvironment(rawValue: value("APP_ENVIRONMENT")),
              let url = URL(string: value("API_BASE_URL")) else {
            fatalError("Invalid environment configuration.")
        }
        return AppConfiguration(environment: environment, baseURL: url,
                                mockUsername: value("MOCK_USERNAME"),
                                mockPassword: value("MOCK_PASSWORD"))
    }
}
