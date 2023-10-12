//
//  PokemonUnitTests.swift
//  PokemonUnitTests
//
//  Created by Furkan Erucar on 10.10.2023.
//

import XCTest
@testable import Pokemon_Test
@testable import Components

final class CardDetailsViewControllerTests: XCTestCase {
    var viewController: CardDetailsViewController!

    override func setUp() {
        super.setUp()
        viewController = UIApplication.getViewController()
        viewController.loadView()
        viewController.viewDidLoad()
    }

    func testViewDidLoad() {
        // Given
        (viewController.interactor as? CardDetailsInteractor)?.cardModel = setCardModel()
        // Then
        viewController.viewDidLoad()
        // When
        XCTAssertEqual(viewController.artistName.text, "Artist: Furkan")
        XCTAssertEqual(viewController.pokemonName.text, "Name: Pikachu")
    }

    func testOrientation() {
        // Given
        let regularTraitCollection = UITraitCollection(verticalSizeClass: .compact)
        // When
        viewController.traitCollectionDidChange(regularTraitCollection)
        // Then
        XCTAssertEqual(viewController.stackView.axis, .vertical)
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
