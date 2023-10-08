//
//  UserDefaultsHelper.swift
//  
//
//  Created by Furkan MobBook on 8.10.2023.
//

import Foundation
import Components

public final class UserDefaultsHelper {
    public static let shared = UserDefaultsHelper()
    private init() {}

    public func save<T: Codable>(_ value: T, for key: UserDefaultsHelperKeys) {
        do {
            var savedData = UserDefaults.standard.array(forKey: key.rawValue) as? [Data] ?? []
            savedData.append(try JSONEncoder().encode(value))
            UserDefaults.standard.set(savedData, forKey: key.rawValue)
        } catch {
            print("Error saving data: \(error)")
        }
    }

    public func load<T: Codable>(for key: UserDefaultsHelperKeys) -> [T] {
        if let savedData = UserDefaults.standard.array(forKey: key.rawValue) as? [Data] {
            return savedData.compactMap { data in
                do {
                    return try JSONDecoder().decode(T.self, from: data)
                } catch {
                    print("Error loading data: \(error)")
                    return nil
                }
            }
        }
        return []
    }

    public func remove(at index: Int, forKey key: UserDefaultsHelperKeys) {
        var savedData = UserDefaults.standard.array(forKey: key.rawValue) as? [Data] ?? []
        guard index >= 0 && index < savedData.count else { return }
        savedData.remove(at: index)
        UserDefaults.standard.set(savedData, forKey: key.rawValue)
    }
}

public enum UserDefaultsHelperKeys: String, CaseIterable {
    case favorite = "FAVORITES"
}
