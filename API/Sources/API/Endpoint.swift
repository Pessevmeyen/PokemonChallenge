//
//  Endpoint.swift
//  
//
//  Created by Furkan Erucar on 10.10.2023.
//

import Foundation
import Alamofire

public protocol EndpointProtocol {
    var path: String { get }
}

public enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case delete = "DELETE"
    case patch = "PATCH"
}

public enum Endpoint {
    case getCards(request: PokemonRequest)
}

extension Endpoint: EndpointProtocol {

    public var path: String {
        switch self {
        case .getCards(request: let response):
            return "v1/cards?hp=gte\((response.health) ?? 0)"
        }
    }
}

