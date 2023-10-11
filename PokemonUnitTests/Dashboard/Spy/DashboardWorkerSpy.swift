//
//  DashboardWorkerSpy.swift
//  PokemonUnitTests
//
//  Created by Furkan MobBook on 11.10.2023.
//

import XCTest
@testable import API
@testable import Pokemon_Test

final class DashboardWorkerSpy: DashboardWorkingLogic {
    func getPokemons(
        request: PokemonRequest, completion: @escaping ((Result<PokemonResponse?, Error>) -> Void)
    ) {
        MockService.readObject(from: "PokemonResponse") { (result: Result<PokemonResponse?, Error>) in
            switch result {
            case let .success(response):
                completion(.success(response))
            case .failure(let failure):
                completion(.failure(failure))
            }
        }
    }
}
