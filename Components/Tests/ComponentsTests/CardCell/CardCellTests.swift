//
//  CardCellTests.swift
//  
//
//  Created by Furkan MobBook on 9.10.2023.
//

import XCTest
@testable import Components

class CardCellTests: XCTestCase {

    var cell: CardCell!

    override func setUp() {
        super.setUp()
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: UICollectionViewFlowLayout())
        CardCell.registerCell(collectionView)
        cell = collectionView.dequeueCell(indexPath: IndexPath(item: 0, section: 0))
    }

    func testAwakeFromNib() {
        // Given
        let font = UIFont.systemFont(ofSize: 16, weight: .bold)
        let textColor = UIColor.systemGreen
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: UICollectionViewFlowLayout())
        // When
        collectionView.register(CardCell.self, bundle: .module)
        cell = collectionView.dequeueCell(indexPath: IndexPath(item: 0, section: 0))
        cell.awakeFromNib()
        // Then
        XCTAssertEqual(cell.cardName.font, font)
        XCTAssertEqual(cell.cardName.textColor, textColor)
    }

    func testSetCell() {
        // Given
        let viewModel = setCardModel()
        // When
        cell.setCell(viewModel: viewModel)
        // Then
        XCTAssertEqual(cell.cardName.text, "Pikachu")
    }

    func setCardModel() -> CardCell.ViewModel {
        .init(
            imageURL: "https://images.pokemontcg.io/det1/6.png",
            imageURLWithHighResolution: "https://images.pokemontcg.io/xyp/XY102_hires.png",
            pokemonName: "Pikachu",
            health: 999
        )
    }
}
