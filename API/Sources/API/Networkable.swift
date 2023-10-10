//
//  Networkable.swift
//  
//
//  Created by Furkan MobBook on 10.10.2023.
//

import Foundation

public extension NetworkingManager {
    static func getCards(request: PokemonRequest, completion: @escaping ((Result<PokemonResponse?, Error>) -> Void)) {
        let endpoint = Endpoint.getCards(request: request)
        fetchData(PokemonResponse.self, endpoint: endpoint, completion: completion)
    }
}
