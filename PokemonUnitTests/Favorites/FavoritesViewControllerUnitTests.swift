//
//  FavoritesViewControllerUnitTests.swift
//  PokemonUnitTests
//
//  Created by Furkan MobBook on 11.10.2023.
//

import XCTest
@testable import Pokemon_Test
@testable import Components
@testable import DataStorage

final class FavoritesViewControllerTests: XCTestCase {
    var viewController: FavoritesViewController!

    override func setUp() {
        super.setUp()
        viewController = UIApplication.getViewController()
        viewController.loadView()
        viewController.viewDidLoad()

        let domain = Bundle.main.bundleIdentifier!
        UserDefaults.standard.removePersistentDomain(forName: domain)
        UserDefaults.standard.synchronize()
    }

    func testNoFavorites() {
        // When
        viewController.viewWillAppear(false)
        // Then
        XCTAssertEqual(viewController.viewModel?.items.count, 0)
    }

    func testFavoritedItems() {
        // Given
        let helper = UserDefaultsHelper.shared
        let key = UserDefaultsHelperKeys.favorite
        let testData = setCardModel()
        // When
        for _ in 0..<2 {
            helper.save(testData, for: key)
        }
        // When
        let loadedData: [CardCell.ViewModel] = helper.load(for: key)
        // Then
        XCTAssertEqual(loadedData.count, 2)
    }

    func setCardModel() -> CardCell.ViewModel {
        .init(
            imageURL: "https://images.pokemontcg.io/det1/6.png",
            imageURLWithHighResolution: "https://images.pokemontcg.io/xyp/XY102_hires.png",
            artistName: "Furkan",
            pokemonName: "Pikachu",
            health: 999
        )
    }
}
