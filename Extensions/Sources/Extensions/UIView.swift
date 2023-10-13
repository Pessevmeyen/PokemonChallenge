//
//  UIView.swift
//  
//
//  Created by Furkan Erucar on 7.10.2023.
//

import Foundation
import UIKit

public extension UIView {
    class var identifier: String {
        String(describing: self)
    }
}
