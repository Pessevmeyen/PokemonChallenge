//
//  DashboardViewControllerTests.swift
//  PokemonUnitTests
//
//  Created by Furkan MobBook on 11.10.2023.
//

import XCTest
@testable import API
@testable import Components
@testable import Pokemon_Test
@testable import DataStorage

final class DashboardViewControllerTests: XCTestCase {
    var viewController: DashboardViewController!
    var router: DashboardRouterSpy!
    var worker: DashboardWorkerSpy!

    override func setUp() {
        super.setUp()
        router = DashboardRouterSpy()
        worker = DashboardWorkerSpy()
        viewController = UIApplication.getViewController()
        let interactor = (viewController.interactor as? DashboardInteractor)
        interactor?.worker = DashboardWorkerSpy()
        viewController.loadView()
        viewController.viewDidLoad()
        viewController.router = router
    }

    func testOnAppearEmptyView() {
        // When
        XCTAssertNil(viewController.viewModel)
    }

    func testDetailFromDashboard() {
        // When
        viewController.collectionView.cardsCollectionViewDelegate?.didSelectItemAt(
            viewController.collectionView,
            at: IndexPath(item: 1, section: 0)
        )
        // Then
        XCTAssertTrue(router.routeToDetailsCalled)
    }

    func testDataFetched() {
        // When
        let searchBar = UISearchBar()
        searchBar.text = "302"
        viewController.searchBar(searchBar, textDidChange: searchBar.text ?? "")
        // Then
        XCTAssertTrue(viewController.activityIndicator.isHidden)
    }

    func testSearchBarOnlyAllowsIntegerCharacters() {
        // Given
        let searchBar = UISearchBar()
        let range = NSRange(location: 0, length: 1)
        let nonNumericReplacementText = "a"
        // When
        let isStringAllowed = viewController.searchBar(
            searchBar,
            shouldChangeTextIn: range,
            replacementText: nonNumericReplacementText
        )
        // Then
        XCTAssertFalse(isStringAllowed)
    }

    func testAddFavorite() {
        // Given
        let favoritedData: [CardCell.ViewModel]?
        let gestureRecognizer = UILongPressGestureRecognizer(
            target: viewController,
            action: #selector(viewController.handleLongPress)
        )
        let domain = Bundle.main.bundleIdentifier ?? ""
        UserDefaults.standard.removePersistentDomain(forName: domain)
        UserDefaults.standard.synchronize()

        let key = UserDefaultsHelperKeys.favorite
        // When
        viewController.collectionView.indexPathForItem(at: .zero)
        gestureRecognizer.state = .began
        viewController.viewModel = Dashboard.Filter.ViewModel()
        viewController.viewModel?.items = setCardModel()
        viewController.collectionView.reloadData()
        viewController.handleLongPress(gesture: gestureRecognizer)
        favoritedData = UserDefaultsHelper.shared.load(for: key)
        // Then
        XCTAssertFalse(favoritedData?.isEmpty ?? true)
    }

    func setCards() -> [Card] {
        [
            .init(
                id: "",
                name: "",
                imageUrl: "",
                imageUrlHighResolution: "",
                hp: "",
                artist: ""
            )
        ]
    }

    func setCardModel() -> [CardCell.ViewModel] {
        [
            .init(imageURL: "", imageURLWithHighResolution: "", pokemonName: "", health: 999)
        ]
    }
}
