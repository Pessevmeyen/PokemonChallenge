//
//  PokemonResponse.swift
//  
//
//  Created by Furkan Erucar on 7.10.2023.
//

import Foundation

public struct PokemonResponse: Codable, Equatable {
    public let cards: [Card]

    enum CodingKeys: String, CodingKey {
        case cards = "cards"
    }

    public static func == (lhs: PokemonResponse, rhs: PokemonResponse) -> Bool {
        lhs.cards == rhs.cards
    }
}

public struct Card: Codable, Equatable {
    public let id: String?
    public let name: String?
    public let imageUrl: String?
    public let imageUrlHighResolution: String?
    public let hp: String?
    public let artist: String?

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case name = "name"
        case imageUrl = "imageUrl"
        case imageUrlHighResolution = "imageUrlHiRes"
        case hp = "hp"
        case artist = "artist"
    }
}
