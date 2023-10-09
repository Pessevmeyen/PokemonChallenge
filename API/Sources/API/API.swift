//
//  API.swift
//  
//
//  Created by Furkan MobBook on 9.10.2023.
//

import Foundation
import Extensions

public enum API {
    static func getURL(with trail: String) -> URL {
        let baseURL = Bundle.main.infoForKey("BASE_URL")
        let urlString = "\(baseURL ?? "")/\(trail)"
        guard let url = URL(string: urlString) else { fatalError("Could not initialize URL '\(urlString)'") }
        return url
    }

    static func getHeaders() -> [String: String] {
        let headers = [String: String]()
        return headers
    }
}
