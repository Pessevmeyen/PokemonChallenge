//
//  DashboardInteractor.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation

protocol DashboardBusinessLogic: AnyObject {
    func fetchCards()
}

protocol DashboardDataStore: AnyObject {
    
}

final class DashboardInteractor: DashboardBusinessLogic, DashboardDataStore {
    
    var presenter: DashboardPresentationLogic?
    var worker: DashboardWorkingLogic = DashboardWorker()

    func fetchCards() {
        presenter?.presentCards(response: .init())
    }
}
