//
//  DashboardRouter.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation
import UIKit

protocol DashboardRoutingLogic: AnyObject {
    func routeToDetails()
}

protocol DashboardDataPassing: AnyObject {
    var dataStore: DashboardDataStore? { get }
}

final class DashboardRouter: DashboardRoutingLogic, DashboardDataPassing {
    
    weak var viewController: DashboardViewController?
    var dataStore: DashboardDataStore?

    func routeToDetails() {
        let storyboard = UIStoryboard(name: "CardDetails", bundle: nil)
        let controller = storyboard.instantiateViewController(identifier: "CardDetailsViewController")
        viewController?.navigationController?.pushViewController(controller, animated: true)
    }
}
