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
    var router: FavoritesRouterSpy!

    override func setUp() {
        super.setUp()
        router = FavoritesRouterSpy()
        viewController = UIApplication.getViewController()
        viewController.loadView()
        viewController.viewDidLoad()
        viewController.router = router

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

        viewController.collectionView.cardsCollectionViewDelegate?.didSelectItemAt(viewController.collectionView, at: IndexPath(item: 1, section: 0))
        // When
        for _ in 0..<2 {
            helper.save(testData, for: key)
        }
        // When
        let loadedData: [CardCell.ViewModel] = helper.load(for: key)
        // Then
        XCTAssertEqual(loadedData.count, 2)
    }

    func testDetailFromFavorites() {
        // When
        viewController.collectionView.cardsCollectionViewDelegate?.didSelectItemAt(
            viewController.collectionView,
            at: IndexPath(item: 1, section: 0)
        )
        // Then
        XCTAssertTrue(router.routeToDetailsCalled)
    }

    func testEdsgsg() {
        // Given
        let collectionView = CardsCollectionView(frame: CGRect(x: 0, y: 0, width: 100, height: 100), collectionViewLayout: UICollectionViewFlowLayout())
        viewController.collectionView = collectionView
        let gesture = UILongPressGestureRecognizer(target: viewController, action: #selector(viewController.handleLongPress))
        // When
        gesture.state = .began
        gesture.location(in: collectionView)
        viewController.handleLongPress(gesture: gesture)
        viewController.collectionView.cardsCollectionViewDelegate?.didSelectItemAt(
            viewController.collectionView,
            at: IndexPath(item: 1, section: 0)
        )
        // Then
        XCTAssertTrue(router.routeToDetailsCalled)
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
