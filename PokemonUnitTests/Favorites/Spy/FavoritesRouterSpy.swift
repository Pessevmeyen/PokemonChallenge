//
//  FavoritesRouterSpy.swift
//  PokemonUnitTests
//
//  Created by Furkan Erucar on 11.10.2023.
//

import XCTest
@testable import Pokemon_Test

final class FavoritesRouterSpy: FavoritesRoutingLogic, FavoritesDataPassing {
    var dataStore: FavoritesDataStore?

    var routeToDetailsCalled = false
    func routeToCardDetails() {
        routeToDetailsCalled = true
    }
}
