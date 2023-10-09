//
//  NetworkingManager.swift
//  
//
//  Created by Furkan MobBook on 7.10.2023.
//

import Foundation
import Alamofire

public protocol NetworkManagerProtocol {
    static func fetchData<T: Decodable>(_ type: T.Type, hpValue: Int, method: HTTPMethod, completion: @escaping ((Result<T?, Error>) -> Void))
}

public class NetworkingManager: NetworkManagerProtocol {
    public static func fetchData<T: Decodable>(
        _ type: T.Type, hpValue: Int, method: HTTPMethod = .get, completion: @escaping ((Result<T?, Error>) -> Void)
    ) {
        let baseUrl = API.getURL(with: "v1/cards?hp=gte\(hpValue)")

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
                        let responseData = try JSONDecoder().decode(T.self, from: data)
                        debugPrint(responseData)
                        completion(.success(responseData))
                    }
                } catch {
                    completion(.failure(error))
                }
            case let .failure(error):
                print("Error: \(error)")
                completion(.failure(error))
            }
        }
    }
}

//TODO: - Burası usecase mi oluyor bunu dosyalama olarak nereye koymalıyım?
public class StubNetworkManager: NetworkManagerProtocol {
    public static func fetchData<T: Decodable>(_ type: T.Type, hpValue: Int, method: HTTPMethod = .get, completion: @escaping ((Result<T?, Error>) -> Void)) {
        let dummyData: T? = nil
        completion(.success(dummyData))
    }
}
