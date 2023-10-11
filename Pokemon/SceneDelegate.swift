//
//  SceneDelegate.swift
//  Pokemon
//
//  Created by Furkan Erucar on 6.10.2023.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        // Use this method to optionally configure and attach the UIWindow `window` to the provided UIWindowScene `scene`.
        // If using a storyboard, the `window` property will automatically be initialized and attached to the scene.
        // This delegate does not imply the connecting scene or session are new (see `application:configurationForConnectingSceneSession` instead).
        guard let _ = (scene as? UIWindowScene) else { return }
        setInitialController(with: window)
    }
}

extension SceneDelegate {
    func setInitialController(with window: UIWindow?) {
        let mainTabBarController = MainTabBarViewController()
        let dashboardViewController = createTabBarItem(
            viewController: DashboardViewController.self,
            title: Constants.TabBar.dashboard,
            imageName: "house",
            selectedImageName: "house.fill",
            selectedImageTintColor: .label
        )

        let favoritesViewController = createTabBarItem(
            viewController: FavoritesViewController.self,
            title: Constants.TabBar.favorites,
            imageName: "heart",
            selectedImageName: "heart.fill",
            selectedImageTintColor: .systemRed
        )
        mainTabBarController.viewControllers = [dashboardViewController, favoritesViewController]
        window?.rootViewController = mainTabBarController
        window?.makeKeyAndVisible()
    }

    private func createTabBarItem(
        viewController: UIViewController.Type,
        title: String,
        imageName: String,
        selectedImageName: String,
        selectedImageTintColor: UIColor
    ) -> UIViewController {
        let storyboard = UIStoryboard(name: title, bundle: nil)
        let viewController: UIViewController = storyboard.instantiateInitialViewController() ?? UIViewController()
        let navigationController = UINavigationController(rootViewController: viewController)
        navigationController.topViewController?.title = title
        navigationController.tabBarItem = UITabBarItem(
            title: title,
            image: UIImage(systemName: imageName),
            selectedImage: UIImage(
                systemName: selectedImageName
            )?.withRenderingMode(.alwaysOriginal).withTintColor(selectedImageTintColor)
        )
        return navigationController
    }
}

