//
//  UIViewController.swift
//  
//
//  Created by Furkan MobBook on 7.10.2023.
//

import Foundation
import UIKit

public extension UIViewController {
    func setDismissKeyboard() {
        let gesture = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        view.addGestureRecognizer(gesture)
    }

    @objc private func handleTap() {
        view.endEditing(true)
    }
}
