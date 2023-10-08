//
//  File.swift
//  
//
//  Created by Furkan MobBook on 7.10.2023.
//

import Foundation

public struct PokemonResponse: Codable {
    public let cards: [Card]

    enum CodingKeys: String, CodingKey {
        case cards = "cards"
    }
}

public struct Card: Codable {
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
        case imageUrlHighResolution = "imageUrlHighResolution"
        case hp = "hp"
        case artist = "artist"
    }
}
