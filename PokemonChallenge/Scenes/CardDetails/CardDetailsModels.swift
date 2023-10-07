//
//  CardDetailsModels.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import Foundation
import UIKit

// swiftlint:disable nesting
enum CardDetails {
    enum Fetch {
        struct Request {}
        
        struct Response {
            let imageURL: String
            let artistName: String
            let pokemonName: String
        }
        
        struct ViewModel {
            let imageURL: String
            let artistName: String
            let pokemonName: String
        }
    }
}
// swiftlint:enable nesting
