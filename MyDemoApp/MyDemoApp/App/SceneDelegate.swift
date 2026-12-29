//
//  SceneDelegate.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import UIKit

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    private var coordinator: AppCoordinator?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }
        let window = UIWindow(windowScene: windowScene)
        coordinator = AppCoordinator(window: window, dependencies: AppDependencies())
        coordinator?.start()
        window.makeKeyAndVisible()
        self.window = window
    }
}
