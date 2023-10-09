//
//  NetworkingManagerTests.swift
//  
//
//  Created by Furkan MobBook on 10.10.2023.
//

import XCTest
@testable import API
@testable import Extensions

class NetworkingManagerTests: XCTestCase {
    func testFetchData() {
        let hpValue = 100
        let expectedResult: Result<PokemonResponse?, Error> = .success(PokemonResponse(cards: setCards()))

        StubNetworkManager.fetchData(PokemonResponse.self, hpValue: hpValue) { result in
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

