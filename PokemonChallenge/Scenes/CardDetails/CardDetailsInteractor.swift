//
//  CardDetailsInteractor.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation

protocol CardDetailsBusinessLogic: AnyObject {
    
}

protocol CardDetailsDataStore: AnyObject {
    
}

final class CardDetailsInteractor: CardDetailsBusinessLogic, CardDetailsDataStore {
    
    var presenter: CardDetailsPresentationLogic?
    var worker: CardDetailsWorkingLogic = CardDetailsWorker()
    
}
