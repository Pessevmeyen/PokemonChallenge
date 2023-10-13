//
//  FavoritesRouter.swift
//  Pokemon
//
//  Created by Furkan Erucar on 6.10.2023.
//

import Foundation
import UIKit

protocol FavoritesRoutingLogic: AnyObject {
    func routeToCardDetails()
}

protocol FavoritesDataPassing: AnyObject {
    var dataStore: FavoritesDataStore? { get }
}

final class FavoritesRouter: FavoritesRoutingLogic, FavoritesDataPassing {

    weak var viewController: FavoritesViewController?
    var dataStore: FavoritesDataStore?

    func routeToCardDetails() {
        let controller: CardDetailsViewController = UIApplication.getViewController()
        controller.router?.dataStore?.cardModel = dataStore?.cardModel
        controller.title = Constants.CardDetails.details
        viewController?.navigationController?.pushViewController(controller, animated: true)
    }
}
