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
        StubNetworkManager.fetchData(
            PokemonResponse.self,
            endpoint: .getCards(request: .init(health: 100))
        ) { [weak self] result in
            switch result {
            case let .success(success):
                completion(.success(success))
            case let .failure(error):
                completion(.failure(error))
            }
        }
    }
}
