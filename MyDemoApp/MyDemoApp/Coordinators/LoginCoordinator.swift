//
//  LoginCoordinator.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import UIKit

final class LoginCoordinator: Coordinator {
    var onFinish: (() -> Void)?

    private let window: UIWindow
    private let dependencies: AppDependencies

    init(window: UIWindow, dependencies: AppDependencies) {
        self.window = window
        self.dependencies = dependencies
    }

    func start() {
        window.rootViewController = LoginViewController(dependencies: dependencies.makeLoginDependencies()) { [weak self] in
            self?.onFinish?()
        }
    }
}
