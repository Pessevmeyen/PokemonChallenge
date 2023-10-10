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

final class DashboardViewControllerTests: XCTestCase {
    var viewController: DashboardViewController!
    var router: DashboardRouterSpy!

    override func setUp() {
        super.setUp()
        router = DashboardRouterSpy()
        viewController = UIApplication.getViewController()
        viewController.loadView()
        viewController.viewDidLoad()
        viewController.router = router
    }

    func testOnAppearEmptyView() {
        // Then
        viewController.viewDidLoad()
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
}
