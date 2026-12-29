//
//  PlaceholderViewController.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import UIKit

/// Used for both Payments and Cards until they have real content.
final class PlaceholderViewController: UIViewController {
    private let icon: String

    init(title: String, icon: String) {
        self.icon = icon
        super.init(nibName: nil, bundle: nil)
        self.title = title
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not supported") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        embed(PlaceholderView(title: title ?? "", icon: icon))
    }
}

