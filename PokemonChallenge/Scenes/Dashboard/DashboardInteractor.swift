//
//  DashboardInteractor.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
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
              let health = request.searchedHealth, health.count >= 2 else {
            presenter?.presentFilteredCards(response: .init(items: nil))
            return
        }
        guard let health = request.searchedHealth else { return }
        NetworkingManager.fetchPokemons(hpValue: health, method: .get) { [weak self] response in
            guard let self else { return }
            cardModels = response?.cards.map {
                .init(
                    imageURL: $0.imageUrl ?? "",
                    imageURLWithHighResolution: $0.imageUrlHighResolution ?? "",
                    artistName: $0.artist,
                    pokemonName: $0.name ?? "",
                    health: Int($0.hp ?? "") ?? 0
                )
            }

            guard let number = Int(health) else { return }
            let filteredCards = cardModels?.filter { $0.health >= number }
            if !(filteredCards?.isEmpty ?? true) {
                cardModels = filteredCards
            }
            presenter?.presentFilteredCards(response: .init(items: filteredCards ?? []))
        } failure: { [weak self] error in
            guard let self else { return }
            presenter?.presentError(with: error.message ?? "")
        }
    }

    func arrangeRoutable(request: Dashboard.RouteToDetail.Request) {
        cardModel = cardModels?[request.index]
        presenter?.presentCardDetails()
    }

    func favoriteCard(request: Dashboard.FavoriteCard.Request) {
        UserDefaultsHelper.shared.save(request.item.self, for: .favorite)
    }
}
