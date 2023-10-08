//
//  FavoritesInteractor.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation
import DataStorage
import Components

protocol FavoritesBusinessLogic: AnyObject {
    func fetchFavoritedCards()
    func arrangeRoutable(request: Dashboard.RouteToDetail.Request)
}

protocol FavoritesDataStore: AnyObject {
    var cardModel: CardCell.ViewModel? { get set }
}

final class FavoritesInteractor: FavoritesBusinessLogic, FavoritesDataStore {

    var presenter: FavoritesPresentationLogic?
    var worker: FavoritesWorkingLogic = FavoritesWorker()
    var cardModel: CardCell.ViewModel?
    var cardModels: [CardCell.ViewModel]?

    func fetchFavoritedCards() {
        cardModels = UserDefaultsHelper.shared.load(for: .favorite)
        presenter?.presentFavoritedCards(response: .init(items: cardModels ?? []))
    }

    func arrangeRoutable(request: Dashboard.RouteToDetail.Request) {
        cardModel = cardModels?[request.index]
        presenter?.presentCardDetails()
    }
}
