//
//  PokemonRequest.swift
//  
//
//  Created by Furkan Erucar on 8.10.2023.
//

import Foundation

public struct PokemonRequest: Codable {
    public let health: Int?

    enum CodingKeys: String, CodingKey {
        case health = "hp"
    }

    public init(health: Int? = nil) {
        self.health = health
    }
}
