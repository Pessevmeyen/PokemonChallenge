//
//  DashboardPresenter.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation

protocol DashboardPresentationLogic: AnyObject {
    func presentCards(response: Dashboard.Cards.Response)
}

final class DashboardPresenter: DashboardPresentationLogic {
    
    weak var viewController: DashboardDisplayLogic?

    func presentCards(response: Dashboard.Cards.Response) {
        viewController?.displayCards(
            viewModel: .init(
                items: [
                    .init(imageURL: "https://images.pokemontcg.io/swsh4/175.png", cardName: "Balpazar"),
                    .init(imageURL: "https://images.pokemontcg.io/swsh4/175.png", cardName: "Balpazar"),
                    .init(imageURL: "https://images.pokemontcg.io/swsh4/175.png", cardName: "Balpazar"),
                    .init(imageURL: "https://images.pokemontcg.io/swsh4/175.png", cardName: "Balpazar"),
                    .init(imageURL: "https://images.pokemontcg.io/swsh4/175.png", cardName: "Balpazar"),
                    .init(imageURL: "https://images.pokemontcg.io/swsh4/175.png", cardName: "Balpazar"),
                    .init(imageURL: "https://images.pokemontcg.io/swsh4/175.png", cardName: "Balpazar"),
                    .init(imageURL: "https://images.pokemontcg.io/swsh4/175.png", cardName: "Balpazar")
                ]
            )
        )
    }
}
