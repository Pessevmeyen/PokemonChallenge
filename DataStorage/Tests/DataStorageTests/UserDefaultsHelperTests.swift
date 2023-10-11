//
//  NetworkingManagerTests.swift
//
//
//  Created by Furkan Erucar on 10.10.2023.
//

import XCTest
@testable import DataStorage

class UserDefaultsHelperTests: XCTestCase {

    override func setUp() {
        super.setUp()
        let domain = Bundle.main.bundleIdentifier!
        UserDefaults.standard.removePersistentDomain(forName: domain)
        UserDefaults.standard.synchronize()
    }

    func testSaveAndLoadToUserDefaults() {
        // Given
        let helper = UserDefaultsHelper.shared
        let key = UserDefaultsHelperKeys.favorite
        let testData = TestData().name
        // When
        for _ in 0..<2 {
            helper.save(testData, for: key)
        }
        let loadedData: [TestData] = helper.load(for: key)
        // Then
        XCTAssertEqual(loadedData.count, 2)
        XCTAssertEqual(loadedData.first?.name, TestData().name)
    }

    func testRemoveFromUserDefaults() {
        // Given
        let helper = UserDefaultsHelper.shared
        let key = UserDefaultsHelperKeys.favorite
        let testData = TestData().name
        // When
        for _ in 0..<2 {
            helper.save(testData, for: key)
        }
        let loadedData: [TestData] = helper.remove(at: 1, forKey: key)
        // Then
        XCTAssertEqual(loadedData.count, 1)
    }

    func testRemoveOutOfRange() {
        // Given
        let helper = UserDefaultsHelper.shared
        let key = UserDefaultsHelperKeys.favorite
        let testData = TestData()
        // When
        helper.save(testData, for: key)
        let loadedData: [TestData] = helper.remove(at: 1, forKey: key)
        // Then
        XCTAssertEqual(loadedData.count, 0)
    }
}

struct TestData: Codable {
    var name: String {
        return "Test Name"
    }
}
