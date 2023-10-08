//
//  CardsCollectionView.swift
//  
//
//  Created by Furkan MobBook on 9.10.2023.
//

import UIKit

public protocol CardsCollectionViewDelegate: AnyObject {
    func didSelectItemAt(_ collectionView: UICollectionView, at indexPath: IndexPath)
}

public class CardsCollectionView: UICollectionView {
    public var viewModel: [CardCell.ViewModel]?
    weak public var cardsCollectionViewDelegate: CardsCollectionViewDelegate?

    override init(frame: CGRect, collectionViewLayout layout: UICollectionViewLayout) {
        super.init(frame: frame, collectionViewLayout: layout)
        commonInit()
    }

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        commonInit()
    }

    private func commonInit() {
        delegate = self
        dataSource = self
        CardCell.registerCell(self)
        setCollectionViewLayout(setGridLayout(), animated: true)
    }

    func setGridLayout() -> UICollectionViewFlowLayout {
        let gridLayout = UICollectionViewFlowLayout()
        gridLayout.scrollDirection = .vertical
        gridLayout.itemSize = CGSize(width: (frame.size.width / 3) + 29, height: (frame.size.height / 3))
        gridLayout.minimumLineSpacing = 5
        gridLayout.minimumInteritemSpacing = 1
        setCollectionViewLayout(gridLayout, animated: true)
        return gridLayout
    }
}

extension CardsCollectionView: UICollectionViewDelegate, UICollectionViewDataSource {
    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel?.count ?? 0
    }

    public func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: CardCell = collectionView.dequeueCell(indexPath: indexPath)
        guard let model = viewModel?[indexPath.row] else { return UICollectionViewCell() }
        cell.setCell(viewModel: model)
        return cell
    }

    public func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        cardsCollectionViewDelegate?.didSelectItemAt(collectionView, at: indexPath)
    }
}
