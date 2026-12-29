//
//  MainCoordinator.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import SwiftUI
import UIKit

final class MainCoordinator: Coordinator {
    var onLogout: (() -> Void)?
    
    private let window: UIWindow
    private let dependencies: AppDependencies
    
    init(window: UIWindow, dependencies: AppDependencies) {
        self.window = window
        self.dependencies = dependencies
    }
    
    func start() {
        // Shared by Home and Profile so the customer is fetched only once.
        let home = dependencies.makeHomeDependencies()
        let viewModel = HomeViewModel(repository: home.customerRepository,
                                      accountRepository: home.accountRepository)
        let profile = ProfileViewController(viewModel: viewModel) { [weak self] in
            self?.onLogout?()
        }
        
        let tabBar = UITabBarController()
        tabBar.viewControllers = [
            tab(HomeViewController(viewModel: viewModel), icon: AppConstants.Icon.home),
            tab(PlaceholderViewController(title: Strings.payments, icon: AppConstants.Icon.payments),
                icon: AppConstants.Icon.payments),
            tab(PlaceholderViewController(title: Strings.cards, icon: AppConstants.Icon.cards), icon: AppConstants.Icon.cards),
            tab(profile, icon: AppConstants.Icon.profile)
        ]
        tabBar.view.tintColor = UIColor(AppTheme.standard.accent)
        window.rootViewController = tabBar
    }
    
}

extension MainCoordinator {
    func tab(_ root: UIViewController, icon: String) -> UINavigationController {
        let navigation = UINavigationController(rootViewController: root)
        navigation.tabBarItem = UITabBarItem(title: root.title, image: UIImage(systemName: icon), selectedImage: nil)
        return navigation
    }
}

