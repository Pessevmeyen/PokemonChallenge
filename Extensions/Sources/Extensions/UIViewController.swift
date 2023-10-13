//
//  UIViewController.swift
//  
//
//  Created by Furkan Erucar on 7.10.2023.
//

import Foundation
import UIKit

public extension UIViewController {
    func setDismissKeyboard() {
        let gesture = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        gesture.cancelsTouchesInView = false
        view.addGestureRecognizer(gesture)
    }

    @objc private func handleTap() {
        view.endEditing(true)
    }
}

public extension UIViewController {
    func showAlert(title: String, message: String, action: (() -> Void)? = nil) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(
            UIAlertAction(title: "Okay", style: .default, handler: { _ in
            action?()
        })
        )
        present(alert, animated: true, completion: nil)
    }
}

public extension UIViewController {
    func addLongPressGesture(to view: UIView, target: Any?, action: Selector?) {
        let longPressGesture = UILongPressGestureRecognizer(target: target, action: action)
        view.addGestureRecognizer(longPressGesture)
    }
}
