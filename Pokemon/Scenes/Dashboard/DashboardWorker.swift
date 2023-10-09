//
//  DashboardWorker.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import API
import Foundation

protocol DashboardWorkingLogic: AnyObject {
    func getPokemons(request: PokemonRequest, completion: @escaping ((Result<PokemonResponse?, Error>) -> Void))
}

final class DashboardWorker: DashboardWorkingLogic {
    func getPokemons(request: PokemonRequest, completion: @escaping ((Result<PokemonResponse?, Error>) -> Void)) {
        NetworkingManager.fetchData(PokemonResponse.self, hpValue: request.health ?? 0, completion: completion)
    }
}
