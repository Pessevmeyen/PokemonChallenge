//
//  DashboardPresenter.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation

protocol DashboardPresentationLogic: AnyObject {
    func presentFilteredCards(response: Dashboard.Filter.Response)
    func presentCardDetails()
    func presentError(with message: String)
}

final class DashboardPresenter: DashboardPresentationLogic {
    
    weak var viewController: DashboardDisplayLogic?

    func presentFilteredCards(response: Dashboard.Filter.Response) {
        viewController?.displayFilteredCards(viewModel: .init(items: response.items))
    }

    func presentCardDetails() {
        viewController?.displayCardDetails()
    }

    func presentError(with message: String) {
        viewController?.displayError(with: message)
    }
}
