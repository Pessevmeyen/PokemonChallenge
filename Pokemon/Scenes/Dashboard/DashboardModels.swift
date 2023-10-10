//
//  DashboardModels.swift
//  Pokemon
//
//  Created by Furkan Erucar on 6.10.2023.
//

import Foundation
import Components

// swiftlint:disable nesting
enum Dashboard {
    
    enum Cards {
        struct Request {}
        
        struct Response {
            let items: [CardCell.ViewModel]
        }
        
        struct ViewModel {
            var items: [CardCell.ViewModel]
        }
    }

    enum Filter {
        struct Request {
            let searchedHealth: String?
        }

        struct Response {
            let items: [CardCell.ViewModel]?
        }

        struct ViewModel {
            let items: [CardCell.ViewModel]?
        }
    }

    enum RouteToDetail {
        struct Request {
            let index: Int
        }

        struct Response {}

        struct ViewModel {}
    }

    enum FavoriteCard {
        struct Request {
            let item: CardCell.ViewModel
        }

        struct Response {}

        struct ViewModel {}
    }

    enum Alert {
        struct Request {}

        struct Response {
            let title: String
            let description: String
        }

        struct ViewModel {
            let title: String
            let description: String
        }
    }
}
// swiftlint:enable nesting
