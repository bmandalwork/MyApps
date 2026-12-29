//
//  LoginViewController.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import UIKit

final class LoginViewController: UIViewController {
    private let dependencies: LoginDependencies

    private let onLogin: () -> Void

    init(dependencies: LoginDependencies, onLogin: @escaping () -> Void) {
        self.dependencies = dependencies
        self.onLogin = onLogin
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not supported") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        let viewModel = LoginViewModel(validate: dependencies.validateLogin, onSuccess: onLogin)
        embed(LoginView(viewModel: viewModel))
    }
}

