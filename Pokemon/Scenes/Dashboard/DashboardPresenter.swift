//
//  DashboardPresenter.swift
//  Pokemon
//
//  Created by Furkan Erucar on 6.10.2023.
//

import Foundation

protocol DashboardPresentationLogic: AnyObject {
    func presentFilteredCards(response: Dashboard.Filter.Response)
    func presentCardDetails()
    func presentAlert(response: Dashboard.Alert.Response)
}

final class DashboardPresenter: DashboardPresentationLogic {
    
    weak var viewController: DashboardDisplayLogic?

    func presentFilteredCards(response: Dashboard.Filter.Response) {
        viewController?.displayFilteredCards(viewModel: .init(items: response.items))
    }

    func presentCardDetails() {
        viewController?.displayCardDetails()
    }

    func presentAlert(response: Dashboard.Alert.Response) {
        viewController?.displayAlert(
            alertModel: .init(
                title: response.title,
                description: response.description
            )
        )
    }
}
