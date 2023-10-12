//
//  DashboardRouter.swift
//  Pokemon
//
//  Created by Furkan Erucar on 6.10.2023.
//

import Foundation
import UIKit

protocol DashboardRoutingLogic: AnyObject {
    func routeToCardDetails()
}

protocol DashboardDataPassing: AnyObject {
    var dataStore: DashboardDataStore? { get }
}

final class DashboardRouter: DashboardRoutingLogic, DashboardDataPassing {
    
    weak var viewController: DashboardViewController?
    var dataStore: DashboardDataStore?

    func routeToCardDetails() {
        let controller: CardDetailsViewController = UIApplication.getViewController()
        controller.router?.dataStore?.cardModel = dataStore?.cardModel
        controller.title = Constants.CardDetails.details
        viewController?.navigationController?.pushViewController(controller, animated: true)
    }
}
