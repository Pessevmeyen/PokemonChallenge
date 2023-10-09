//
//  CardsCollectionViewTests.swift
//  
//
//  Created by Furkan MobBook on 9.10.2023.
//

import XCTest
@testable import Components

class CardsCollectionViewTests: XCTestCase {
    var collectionView: CardsCollectionView!
    var delegate: CardsCollectionViewDelegateSpy!

    override func setUp() {
        super.setUp()
        let layout = UICollectionViewFlowLayout()
        collectionView = CardsCollectionView(frame: CGRect(x: 0, y: 0, width: 320, height: 480), collectionViewLayout: layout)
        delegate = CardsCollectionViewDelegateSpy()
        collectionView.cardsCollectionViewDelegate = delegate
    }

    func testNumberOfRowsInSection() {
        // Given
        let viewModel = setCardModel()
        // When
        collectionView.viewModel = viewModel
        let numberOfItems = collectionView.collectionView(collectionView, numberOfItemsInSection: 0)
        // Then
        XCTAssertEqual(numberOfItems, viewModel.count)
    }

    func testCellForItemAt() {
        // Given
        collectionView.viewModel = setCardModel()
        // When
        let cell = collectionView.collectionView(collectionView, cellForItemAt: IndexPath(item: 1, section: 0)) as? CardCell
        // Then
        XCTAssertEqual(cell?.cardName.text, "Charmander")
    }

    func testDidSelectItem() {
        // Given
        let indexPath = IndexPath(item: 0, section: 0)
        let viewModel = setCardModel()
        // When
        collectionView.viewModel = viewModel
        let numberOfItems = collectionView.collectionView(collectionView, numberOfItemsInSection: 0)
        collectionView.delegate?.collectionView?(collectionView, didSelectItemAt: indexPath)
        // Then
        XCTAssertTrue(delegate.didSelectItemAtCalled)
        XCTAssertEqual(delegate.selectedIndexPath, indexPath)
    }

    func setCardModel() -> [CardCell.ViewModel] {
        [
            .init(
                imageURL: "https://images.pokemontcg.io/det1/6.png",
                imageURLWithHighResolution: "https://images.pokemontcg.io/xyp/XY102_hires.png",
                pokemonName: "Pikachu",
                health: 999
            ),
            .init(
                imageURL: "https://images.pokemontcg.io/det1/6.png",
                imageURLWithHighResolution: "https://images.pokemontcg.io/xyp/XY102_hires.png",
                pokemonName: "Charmander",
                health: 888
            ),
            .init(
                imageURL: "https://images.pokemontcg.io/det1/6.png",
                imageURLWithHighResolution: "https://images.pokemontcg.io/xyp/XY102_hires.png",
                pokemonName: "Charizard",
                health: 777
            )
        ]
    }
}
