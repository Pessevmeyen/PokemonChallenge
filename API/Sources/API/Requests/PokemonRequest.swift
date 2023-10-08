//
//  File.swift
//  
//
//  Created by Furkan MobBook on 8.10.2023.
//

import Foundation

public struct PokemonRequest: Codable {
    public let health: String?

    enum CodingKeys: String, CodingKey {
        case health = "hp"
    }

    public init(health: String? = nil) {
        self.health = health
    }
}
