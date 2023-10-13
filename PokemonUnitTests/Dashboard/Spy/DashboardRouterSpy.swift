//
//  DashboardRouterSpy.swift
//  PokemonUnitTests
//
//  Created by Furkan Erucar on 11.10.2023.
//

import XCTest
@testable import Pokemon_Test

final class DashboardRouterSpy: DashboardRoutingLogic, DashboardDataPassing {
    var dataStore: DashboardDataStore?

    var routeToDetailsCalled = false
    func routeToCardDetails() {
        routeToDetailsCalled = true
    }
}
