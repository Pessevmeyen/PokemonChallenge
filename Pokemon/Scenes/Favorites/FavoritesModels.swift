//
//  FavoritesModels.swift
//  Pokemon
//
//  Created by Furkan Erucar on 6.10.2023.
//

import Foundation
import Components

// swiftlint:disable nesting
enum Favorites {
    enum FavoritedCards {
        struct Request {}

        struct Response {
            let items: [CardCell.ViewModel]
            let isUnFavorited: Bool
        }

        struct ViewModel {
            var items: [CardCell.ViewModel]
            let isUnFavorited: Bool
            let title: String?
            let description: String?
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
