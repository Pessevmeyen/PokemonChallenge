//
//  FavoritesPresenter.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation

protocol FavoritesPresentationLogic: AnyObject {
    func presentFavoritedCards(response: Favorites.FavoritedCards.Response)
    func presentCardDetails()
}

final class FavoritesPresenter: FavoritesPresentationLogic {

    weak var viewController: FavoritesDisplayLogic?

    func presentFavoritedCards(response: Favorites.FavoritedCards.Response) {
        viewController?.displayFavoritedCards(viewModel: .init(items: response.items))
    }

    func presentCardDetails() {
        viewController?.displayCardDetails()
    }
}
