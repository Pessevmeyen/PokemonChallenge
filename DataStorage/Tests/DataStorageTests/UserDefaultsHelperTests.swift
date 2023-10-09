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
        let testData = TestData(name: "Test Name")
        // When
        for _ in 0..<2 {
            helper.save(testData, for: key)
        }
        let loadedData: [TestData] = helper.load(for: key)
        // Then
        XCTAssertEqual(loadedData.count, 2)
        XCTAssertEqual(loadedData.first?.name, "Test Name")
    }

    func testRemoveFromUserDefaults() {
        // Given
        let helper = UserDefaultsHelper.shared
        let key = UserDefaultsHelperKeys.favorite
        let testData = TestData(name: "Test Name")
        // When
        for _ in 0..<2 {
            helper.save(testData, for: key)
        }
        helper.remove(at: 1, forKey: key)
        let loadedData: [TestData] = helper.load(for: key)
        // Then
        XCTAssertEqual(loadedData.count, 1)
    }

    func testRemoveOutOfRange() {
        // Given
        let helper = UserDefaultsHelper.shared
        let key = UserDefaultsHelperKeys.favorite
        let testData = TestData(name: "Test Name")
        // When
        helper.save(testData, for: key)
        helper.remove(at: 1, forKey: key)
        let loadedData: [TestData] = helper.load(for: key)
        // Then
        XCTAssertEqual(loadedData.count, 1)
    }
}

struct TestData: Codable {
    let name: String
}
