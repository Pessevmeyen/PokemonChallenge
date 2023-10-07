//
//  ResponseError.swift
//  
//
//  Created by Furkan MobBook on 7.10.2023.
//

import Foundation

public class ResponseError {
    public var code: String?
    public var message: String?

    public init(code: String, message: String) {
        self.code = code
        self.message = message
    }
}
