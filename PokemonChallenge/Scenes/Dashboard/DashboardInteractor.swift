//
//  DashboardInteractor.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation
import Components

protocol DashboardBusinessLogic: AnyObject {
    func fetchCards()
    func filterCards(request: Dashboard.Filter.Request)
    func arrangeRoutable(request: Dashboard.RouteToDetail.Request)
}

protocol DashboardDataStore: AnyObject {
    var cardModel: CardCell.ViewModel? { get set }
}

final class DashboardInteractor: DashboardBusinessLogic, DashboardDataStore {
    var presenter: DashboardPresentationLogic?
    var worker: DashboardWorkingLogic = DashboardWorker()
    var cardModel: CardCell.ViewModel?
    var cardModels: [CardCell.ViewModel]?
    var filteredCardModels: [CardCell.ViewModel]?

    func fetchCards() {
        cardModels = setCards()
        presenter?.presentCards(response: .init(items: setCards()))
    }

    func filterCards(request: Dashboard.Filter.Request) {
        guard let isSearched = request.searchedHealth?.isEmpty, !isSearched else {
            cardModels = setCards()
            presenter?.presentFilteredCards(response: .init(items: cardModels ?? []))
            return
        }
        let number = Int(request.searchedHealth ?? "")
        let filteredCards = cardModels?.filter { $0.health == number }
        if !(filteredCards?.isEmpty ?? true) {
            cardModels = filteredCards
        }
        presenter?.presentFilteredCards(response: .init(items: filteredCards ?? []))
    }

    func arrangeRoutable(request: Dashboard.RouteToDetail.Request) {
        cardModel = cardModels?[request.index]
        presenter?.presentCardDetails()
    }
}

extension DashboardInteractor {
    func setCards() -> [CardCell.ViewModel] {
        [
            .init(
                imageURL: "https://images.pokemontcg.io/swsh4/175_hires.png",
                artistName: "kawayoo",
                pokemonName: "Balpazar",
                health: 100
            ),
            .init(imageURL: "https://images.pokemontcg.io/swsh4/175_hires.png", artistName: "furkan", pokemonName: "Çarizart", health: 200),
            .init(imageURL: "https://images.pokemontcg.io/swsh4/175_hires.png", artistName: "mehmet", pokemonName: "Alakazam 4", health: 150),
            .init(imageURL: "https://images.pokemontcg.io/swsh4/175_hires.png", artistName: "poke", pokemonName: "Hariyama ex", health: 70),
            .init(imageURL: "https://images.pokemontcg.io/swsh4/175.png", artistName: "bir şeyler", pokemonName: "Aggron", health: 50),
            .init(imageURL: "https://images.pokemontcg.io/swsh4/175.png", artistName: "sallayacak şey bulamadım", pokemonName: "Bubbles", health: 10),
            .init(imageURL: "https://images.pokemontcg.io/swsh4/175.png", artistName: "neyse", pokemonName: "Blossom", health: 500),
            .init(imageURL: "https://images.pokemontcg.io/swsh4/175.png", artistName: "son", pokemonName: "Stella", health: 250)
        ]
    }
}
