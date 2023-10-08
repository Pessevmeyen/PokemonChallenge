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
    func arrangeRoutable(request: Favorites.SelectedCard.Request)
    func unFavoriteCard(request: Favorites.SelectedCard.Request)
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
        cardModels = fetchCards()
        presenter?.presentFavoritedCards(response: .init(items: cardModels ?? []))
    }

    func arrangeRoutable(request: Favorites.SelectedCard.Request) {
        cardModel = cardModels?[request.index]
        presenter?.presentCardDetails()
    }

    func unFavoriteCard(request: Favorites.SelectedCard.Request) {
        UserDefaultsHelper.shared.remove(at: request.index, forKey: .favorite)
        cardModels = fetchCards()
        presenter?.presentFavoritedCards(response: .init(items: cardModels ?? []))
    }

    func fetchCards() -> [CardCell.ViewModel] {
        return UserDefaultsHelper.shared.load(for: .favorite)
    }
}
