//
//  FavoritesInteractor.swift
//  Pokemon
//
//  Created by Furkan Erucar on 6.10.2023.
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
        cardModels = UserDefaultsHelper.shared.load(for: .favorite)
        presenter?.presentFavoritedCards(
            response: .init(
                items: cardModels ?? [],
                isUnFavorited: false
            )
        )
    }

    func arrangeRoutable(request: Favorites.SelectedCard.Request) {
        cardModel = cardModels?[request.index]
        presenter?.presentCardDetails()
    }

    func unFavoriteCard(request: Favorites.SelectedCard.Request) {
        let updatedCards: [CardCell.ViewModel] = UserDefaultsHelper.shared.remove(
            at: request.index,
            forKey: .favorite
        )
        cardModels = updatedCards
        presenter?.presentFavoritedCards(
            response: .init(
                items: cardModels ?? [],
                isUnFavorited: true
            )
        )
    }
}
