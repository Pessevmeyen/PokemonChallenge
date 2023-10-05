//
//  FavoritesInteractor.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation

protocol FavoritesBusinessLogic: AnyObject {
    
}

protocol FavoritesDataStore: AnyObject {
    
}

final class FavoritesInteractor: FavoritesBusinessLogic, FavoritesDataStore {
    
    var presenter: FavoritesPresentationLogic?
    var worker: FavoritesWorkingLogic = FavoritesWorker()
    
}
