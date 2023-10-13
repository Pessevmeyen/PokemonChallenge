//
//  UserDefaultsHelper.swift
//  
//
//  Created by Furkan Erucar on 8.10.2023.
//

import Foundation

/// A helper class for managing UserDefaults operations.
public final class UserDefaultsHelper {
    public static let shared = UserDefaultsHelper()
    private init() {}

    /// Saves a Codable value to UserDefaults for a specific key.
    ///
    /// - Parameters:
    ///   - value: The value to be saved. Must conform to Codable protocol.
    ///   - key: The key under which to save the value.
    public func save<T: Codable>(_ value: T, for key: UserDefaultsHelperKeys) {
        do {
            var savedData = UserDefaults.standard.array(forKey: key.rawValue) as? [Data] ?? []
            savedData.append(try JSONEncoder().encode(value))
            UserDefaults.standard.set(savedData, forKey: key.rawValue)
        } catch {
            print("Error saving data: \(error)")
        }
    }

    /// Loads an array of Codable values from UserDefaults for a specific key.
    ///
    /// - Parameter key: The key under which the values are saved.
    /// - Returns: An array of decoded values.
    public func load<T: Codable>(for key: UserDefaultsHelperKeys) -> [T] {
        if let savedData = UserDefaults.standard.array(forKey: key.rawValue) as? [Data] {
            return savedData.compactMap { data in
                do {
                    let decodedData = try JSONDecoder().decode(T.self, from: data)
                    return decodedData
                } catch {
                    print("Error loading data: \(error)")
                    return nil
                }
            }
        }
        return []
    }

    /// Removes a value at a specific index for a specific key in UserDefaults.
    ///
    /// - Parameters:
    ///   - index: The index of the value to be removed.
    ///   - key: The key under which the values are saved.
    public func remove<T: Codable>(at index: Int, forKey key: UserDefaultsHelperKeys) -> [T] {
        var savedData = UserDefaults.standard.array(forKey: key.rawValue) as? [Data] ?? []
        guard index < savedData.count else { return [] }
        savedData.remove(at: index)
        UserDefaults.standard.set(savedData, forKey: key.rawValue)
        return load(for: .favorite)
    }
}

/// Enum representing keys for UserDefaults.
public enum UserDefaultsHelperKeys: String, CaseIterable {
    /// The keys for saving items.
    case favorite = "FAVORITES"
}
