//
//  FavoritesRouter.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation
import UIKit

protocol FavoritesRoutingLogic: AnyObject {
    func routeToDetails()
}

protocol FavoritesDataPassing: AnyObject {
    var dataStore: FavoritesDataStore? { get }
}

final class FavoritesRouter: FavoritesRoutingLogic, FavoritesDataPassing {

    weak var viewController: FavoritesViewController?
    var dataStore: FavoritesDataStore?

    func routeToDetails() {
        let controller: CardDetailsViewController = UIApplication.getViewController()
        controller.router?.dataStore?.cardModel = dataStore?.cardModel
        controller.title = "Details"
        viewController?.navigationController?.pushViewController(controller, animated: true)
    }
}
