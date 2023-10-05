//
//  DashboardRouter.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation

protocol DashboardRoutingLogic: AnyObject {
    
}

protocol DashboardDataPassing: AnyObject {
    var dataStore: DashboardDataStore? { get }
}

final class DashboardRouter: DashboardRoutingLogic, DashboardDataPassing {
    
    weak var viewController: DashboardViewController?
    var dataStore: DashboardDataStore?
    
}
