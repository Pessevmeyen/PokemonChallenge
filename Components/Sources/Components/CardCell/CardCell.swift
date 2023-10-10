//
//  CardCell.swift
//  
//
//  Created by Furkan Erucar on 7.10.2023.
//

import UIKit
import Extensions
import Kingfisher

public class CardCell: UICollectionViewCell {
    @IBOutlet var imageView: UIImageView!
    @IBOutlet var cardName: UILabel!

    public static func registerCell(_ collectionView: UICollectionView) {
        collectionView.register(CardCell.self, bundle: .module)
    }

    public override func awakeFromNib() {
        super.awakeFromNib()
        cardName.font = .systemFont(ofSize: 16, weight: .bold)
        cardName.textColor = .systemGreen
    }

    public func setCell(viewModel: CardCell.ViewModel) {
        imageView.kf.setImage(with: URL(string: viewModel.imageURL))
        cardName.text = viewModel.pokemonName
    }
}


