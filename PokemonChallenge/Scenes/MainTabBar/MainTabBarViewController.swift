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
        setTabBarItems()
    }

    private func setTabBarAttributes() {
        tabBar.tintColor = .label
        tabBar.layer.borderWidth = 1.0
        tabBar.layer.borderColor = UIColor.lightGray.cgColor
        delegate = self
    }

    private func setTabBarItems() {
        let dashboard = UINavigationController(rootViewController: DashboardViewController())
        dashboard.topViewController?.title = "Dashboard"
        dashboard.tabBarItem = UITabBarItem(
            title: "Dashboard",
            image: UIImage(systemName: "house"),
            selectedImage: UIImage(systemName: "house.fill")
        )

        let favorites = UINavigationController(rootViewController: FavoritesViewController())
        favorites.topViewController?.title = "Favorites"
        favorites.tabBarItem = UITabBarItem(
            title: "Favorites",
            image: UIImage(systemName: "heart"),
            selectedImage: UIImage(systemName: "heart.fill")
        )

        viewControllers = [dashboard , favorites]
    }
}
