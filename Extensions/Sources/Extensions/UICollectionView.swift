//
//  UICollectionView.swift
//  
//
//  Created by Furkan Erucar on 7.10.2023.
//

import Foundation
import UIKit

public extension UICollectionView {
    func register(_ type: UICollectionViewCell.Type, bundle: Bundle) {
        register(
            UINib(nibName: type.identifier, bundle: bundle),
            forCellWithReuseIdentifier: type.identifier
        )
    }

    func dequeueCell<CellType: UICollectionViewCell>(indexPath: IndexPath) -> CellType {
        guard let cell = dequeueReusableCell(withReuseIdentifier: CellType.identifier, for: indexPath) as? CellType
        else {
            fatalError("Wrong type of cell \(CellType.Type.self)")
        }
        return cell
    }
}
