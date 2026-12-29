//
//  AppCoordinator.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import UIKit

final class AppCoordinator: Coordinator {
    private let window: UIWindow
    private let dependencies: AppDependencies
    private var child: Coordinator?
    
    init(window: UIWindow, dependencies: AppDependencies) {
        self.window = window
        self.dependencies = dependencies
    }
    
    func start() {
        showLogin()
    }
}

private extension AppCoordinator {
    
    func showLogin() {
        let loginCoordinator = LoginCoordinator(
            window: window,
            dependencies: dependencies
        )
        loginCoordinator.onFinish = { [weak self] in self?.showMain() }
        child = loginCoordinator
        loginCoordinator.start()
    }
    
    func showMain() {
        let coordinator = MainCoordinator(window: window, dependencies: dependencies)
        coordinator.onLogout = { [weak self] in
            self?.showLogin()
        }
        child = coordinator
        coordinator.start()
    }
}
