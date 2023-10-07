//
//  DashboardPresenter.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation

protocol DashboardPresentationLogic: AnyObject {
    func presentCards(response: Dashboard.Cards.Response)
    func presentFilteredCards(response: Dashboard.Filter.Response)
    func presentCardDetails()
}

final class DashboardPresenter: DashboardPresentationLogic {
    
    weak var viewController: DashboardDisplayLogic?

    func presentCards(response: Dashboard.Cards.Response) {
        viewController?.displayCards(viewModel: .init(items: response.items))
    }

    func presentFilteredCards(response: Dashboard.Filter.Response) {
        viewController?.displayFilteredCards(viewModel: .init(items: response.items))
    }

    func presentCardDetails() {
        viewController?.displayCardDetails()
    }
}
