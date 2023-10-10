//
//  FavoritesRouterSpy.swift
//  PokemonUnitTests
//
//  Created by Furkan MobBook on 11.10.2023.
//

import XCTest
@testable import Pokemon_Test

final class FavoritesRouterSpy: FavoritesRoutingLogic, FavoritesDataPassing {
    var dataStore: FavoritesDataStore?

    var routeToDetailsCalled = false
    func routeToDetails() {
        routeToDetailsCalled = true
    }
}
