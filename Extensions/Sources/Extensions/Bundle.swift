//
//  Bundle.swift
//  
//
//  Created by Furkan MobBook on 9.10.2023.
//

import Foundation

public extension Bundle {
    func infoForKey(_ key: String) -> String? {
        (infoDictionary?[key] as? String)?.replacingOccurrences(of: "\\", with: "")
    }
}
