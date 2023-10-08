//
//  File.swift
//  
//
//  Created by Furkan MobBook on 7.10.2023.
//

import Foundation
import Alamofire

public class NetworkingManager {
    public static func fetchPokemons(
        hpValue: String,
        method: HTTPMethod,
        success: @escaping(PokemonResponse?) -> Void,
        failure: @escaping(ResponseError) -> Void
    ) {
        let baseUrl = "https://api.pokemontcg.io/v1/cards?hp=gte\(hpValue)"

        AF.request(
            baseUrl,
            method: method,
            parameters: nil,
            encoding: JSONEncoding.default,
            headers: HTTPHeaders.default,
            interceptor: nil
        ).response { response in
            switch response.result {
            case .success:
                do {
                    if let data = response.data {
                        let pokemonData = try JSONDecoder().decode(PokemonResponse.self, from: data)
                        success(pokemonData)
                    }
                } catch {
                    failure(ResponseError.init(code: 0, message: error.localizedDescription))
                    print("Error Decoding: \(error)")
                }
            case let .failure(error):
                print("Error: \(error)")
                let errorBlock = ResponseError(code: error.responseCode ?? 0, message: error.localizedDescription)
                failure(errorBlock)
            }
        }
    }
}
