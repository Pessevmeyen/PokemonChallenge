//
//  CardDetailsRouter.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation

protocol CardDetailsRoutingLogic: AnyObject {
    
}

protocol CardDetailsDataPassing: AnyObject {
    var dataStore: CardDetailsDataStore? { get }
}

final class CardDetailsRouter: CardDetailsRoutingLogic, CardDetailsDataPassing {
    
    weak var viewController: CardDetailsViewController?
    var dataStore: CardDetailsDataStore?
    
}
