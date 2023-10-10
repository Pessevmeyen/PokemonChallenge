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
}

public enum Endpoint {
    case getCards(request: PokemonRequest)
}

extension Endpoint: EndpointProtocol {

    public var path: String {
        switch self {
        case .getCards(request: let request):
            return "v1/cards?hp=gte\((request.health) ?? 0)"
        }
    }
}
