//
//  FavoritesModels.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation
import Components

// swiftlint:disable nesting
enum Favorites {
    enum FavoritedCards {
        struct Request {}

        struct Response {
            let items: [CardCell.ViewModel]
        }

        struct ViewModel {
            var items: [CardCell.ViewModel]
        }
    }

    enum SelectedCard {
        struct Request {
            let index: Int
        }

        struct Response {}

        struct ViewModel {}
    }
}
// swiftlint:enable nesting
