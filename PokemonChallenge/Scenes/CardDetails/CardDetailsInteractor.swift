//
//  CardDetailsInteractor.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation
import Components

protocol CardDetailsBusinessLogic: AnyObject {
    func fetchUIElements()
}

protocol CardDetailsDataStore: AnyObject {
    var cardModel: CardCell.ViewModel? { get set }
}

final class CardDetailsInteractor: CardDetailsBusinessLogic, CardDetailsDataStore {
    
    var presenter: CardDetailsPresentationLogic?
    var worker: CardDetailsWorkingLogic = CardDetailsWorker()
    var cardModel: CardCell.ViewModel?

    func fetchUIElements() {
        presenter?.presentUIElements(
            response: .init(
                imageURL: cardModel?.imageURLWithHighResolution ?? "",
                artistName: cardModel?.artistName ?? "",
                pokemonName: cardModel?.pokemonName ?? ""
            )
        )
    }
}
