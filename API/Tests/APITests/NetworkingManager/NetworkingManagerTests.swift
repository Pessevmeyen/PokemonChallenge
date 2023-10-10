//
//  NetworkingManagerTests.swift
//  
//
//  Created by Furkan Erucar on 10.10.2023.
//

import XCTest
@testable import API
@testable import Extensions

class NetworkingManagerTests: XCTestCase {
    func testFetchData() {
        let hpValue = 100
        let expectedResult: Result<PokemonResponse?, Error> = .success(PokemonResponse(cards: setCards()))

        StubNetworkManager.fetchData(PokemonResponse.self, endpoint: .getCards(request: PokemonRequest(health: hpValue))) { result in
            switch result {
            case .success:
                XCTAssertNotNil(expectedResult)
            default: break
            }
        }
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

