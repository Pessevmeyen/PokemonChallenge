//
//  CardDetailsPresenter.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation

protocol CardDetailsPresentationLogic: AnyObject {
    func presentUIElements(response: CardDetails.Fetch.Response)
}

final class CardDetailsPresenter: CardDetailsPresentationLogic {
    
    weak var viewController: CardDetailsDisplayLogic?

    func presentUIElements(response: CardDetails.Fetch.Response) {
        viewController?.displayUIElements(
            viewModel: .init(
                imageURL: response.imageURL,
                artistName: "Artist: \(response.artistName)",
                pokemonName: "Name: \(response.pokemonName)"
            )
        )
    }
}
