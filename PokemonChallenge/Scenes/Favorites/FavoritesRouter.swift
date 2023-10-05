//
//  FavoritesRouter.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation

protocol FavoritesRoutingLogic: AnyObject {
    
}

protocol FavoritesDataPassing: AnyObject {
    var dataStore: FavoritesDataStore? { get }
}

final class FavoritesRouter: FavoritesRoutingLogic, FavoritesDataPassing {
    
    weak var viewController: FavoritesViewController?
    var dataStore: FavoritesDataStore?
    
}
