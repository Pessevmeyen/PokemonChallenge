//
//  FavoritesPresenter.swift
//  Pokemon
//
//  Created by Furkan Erucar on 6.10.2023.
//

import Foundation

protocol FavoritesPresentationLogic: AnyObject {
    func presentFavoritedCards(response: Favorites.FavoritedCards.Response)
    func presentCardDetails()
}

final class FavoritesPresenter: FavoritesPresentationLogic {

    weak var viewController: FavoritesDisplayLogic?

    func presentFavoritedCards(response: Favorites.FavoritedCards.Response) {
        viewController?.displayFavoritedCards(
            viewModel: .init(
                items: response.items,
                isUnFavorited: response.isUnFavorited
            )
        )
    }

    func presentCardDetails() {
        viewController?.displayCardDetails()
    }
}
