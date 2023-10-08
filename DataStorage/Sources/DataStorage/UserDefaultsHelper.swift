//
//  File.swift
//  
//
//  Created by Furkan MobBook on 8.10.2023.
//

import Foundation

public final class UserDefaultsHelper {
    public static let shared = UserDefaultsHelper()

    private init() {}

    public func saveFavoriteData(_ data: Data) {
        do {
            let encodedData = try JSONEncoder().encode(data)
            UserDefaults.standard.set(encodedData, forKey: "favoriteData")
        } catch {
            print("Error encoding favorite data: \(error)")
        }
    }

    public func loadFavoriteData(with key: String) -> Data? {
        if let encodedData = UserDefaults.standard.data(forKey: key) {
            do {
                let decodedData = try JSONDecoder().decode(Data.self, from: encodedData)
                return decodedData
            } catch {
                print("Error decoding favorite data: \(error)")
            }
        }
        return nil
    }
}
