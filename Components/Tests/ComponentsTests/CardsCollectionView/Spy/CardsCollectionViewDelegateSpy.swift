//
//  CardsCollectionViewDelegateSpy.swift
//  
//
//  Created by Furkan MobBook on 9.10.2023.
//

import XCTest
@testable import Components

final class CardsCollectionViewDelegateSpy: CardsCollectionViewDelegate {

    var selectedIndexPath: IndexPath?

    var didSelectItemAtCalled = false
    func didSelectItemAt(_ collectionView: UICollectionView, at indexPath: IndexPath) {
        didSelectItemAtCalled = true
        selectedIndexPath = indexPath
    }
}
