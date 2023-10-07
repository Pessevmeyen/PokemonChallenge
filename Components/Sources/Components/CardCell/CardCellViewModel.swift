//
//  CardCellViewModel.swift
//  
//
//  Created by Furkan MobBook on 7.10.2023.
//

import Foundation
import UIKit

public extension CardCell {
    struct ViewModel {
        public let imageURL: String
        public let artistName: String?
        public let pokemonName: String
        public let health: Int

        public init(imageURL: String, artistName: String? = nil, pokemonName: String, health: Int) {
            self.imageURL = imageURL
            self.artistName = artistName
            self.pokemonName = pokemonName
            self.health = health
        }
    }
}
