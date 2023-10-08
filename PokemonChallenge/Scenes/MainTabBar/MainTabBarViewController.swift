//
//  MainTabBarViewController.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import UIKit

class MainTabBarViewController: UITabBarController, UITabBarControllerDelegate {

    override func viewDidLoad() {
        super.viewDidLoad()
        setTabBarAttributes()
    }

    private func setTabBarAttributes() {
        tabBar.tintColor = .label
        tabBar.layer.borderWidth = 1.0
        tabBar.layer.borderColor = UIColor.lightGray.cgColor
        tabBar.layer.cornerRadius = 24
        delegate = self
    }
}
