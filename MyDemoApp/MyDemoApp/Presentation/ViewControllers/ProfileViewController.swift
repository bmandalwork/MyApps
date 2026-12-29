//
//  ProfileViewController.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import UIKit

final class ProfileViewController: UIViewController {
    private let viewModel: HomeViewModel
    private let onLogout: () -> Void

    init(viewModel: HomeViewModel, onLogout: @escaping () -> Void) {
        self.viewModel = viewModel
        self.onLogout = onLogout
        super.init(nibName: nil, bundle: nil)
        title = Strings.profile
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not supported") }

    override func viewDidLoad() {
        super.viewDidLoad()
        embed(ProfileView(viewModel: viewModel, onLogout: onLogout))
    }
}

