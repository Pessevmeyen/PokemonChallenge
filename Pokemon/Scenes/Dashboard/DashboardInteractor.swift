//
//  DashboardInteractor.swift
//  Pokemon
//
//  Created by Furkan Erucar on 6.10.2023.
//

import Foundation
import Components
import API
import DataStorage

protocol DashboardBusinessLogic: AnyObject {
    func filterCards(request: Dashboard.Filter.Request)
    func arrangeRoutable(request: Dashboard.RouteToDetail.Request)
    func favoriteCard(request: Dashboard.FavoriteCard.Request)
}

protocol DashboardDataStore: AnyObject {
    var cardModel: CardCell.ViewModel? { get set }
}

final class DashboardInteractor: DashboardBusinessLogic, DashboardDataStore {
    var presenter: DashboardPresentationLogic?
    var worker: DashboardWorkingLogic = DashboardWorker()
    var cardModel: CardCell.ViewModel?
    var cardModels: [CardCell.ViewModel]?

    func filterCards(request: Dashboard.Filter.Request) {
        guard let isSearched = request.searchedHealth?.isEmpty, !isSearched,
              let searchedHealth = request.searchedHealth, searchedHealth.count >= 2,
                let health = Int(request.searchedHealth ?? "") else {
            presenter?.presentFilteredCards(response: .init(items: nil))
            return
        }

        let request = PokemonRequest(
            health: health
        )

        worker.getPokemons(request: request) { [weak self] result in
            guard let self else { return }
            switch result {
            case let .success(response):
                cardModels = response?.cards.map {
                    .init(
                        imageURL: $0.imageUrl ?? "",
                        imageURLWithHighResolution: $0.imageUrlHighResolution ?? "",
                        artistName: $0.artist,
                        pokemonName: $0.name ?? "",
                        health: Int($0.hp ?? "") ?? 0
                    )
                }
                presenter?.presentFilteredCards(response: .init(items: cardModels ?? []))
            case let .failure(error):
                presenter?.presentAlert(
                    response: .init(
                        title: "Error",
                        description: error.localizedDescription
                    )
                )
            }
        }
    }

    func arrangeRoutable(request: Dashboard.RouteToDetail.Request) {
        cardModel = cardModels?[request.index]
        presenter?.presentCardDetails()
    }

    func favoriteCard(request: Dashboard.FavoriteCard.Request) {
        let item = request.item
        UserDefaultsHelper.shared.save(item, for: .favorite)
        let loaded: [CardCell.ViewModel] = UserDefaultsHelper.shared.load(for: .favorite)
        print(loaded)
        print(loaded.count)
        presenter?.presentAlert(
            response: .init(
                title: "Successfully Saved",
                description: "The Card has successfully added to favorites"
            )
        )
    }
}
