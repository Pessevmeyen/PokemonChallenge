//
//  CardCell.swift
//  
//
//  Created by Furkan MobBook on 7.10.2023.
//

import UIKit
import Extensions
import SDWebImage

public class CardCell: UICollectionViewCell {
    @IBOutlet var imageView: UIImageView!
    @IBOutlet var cardName: UILabel!

    public static func registerCell(_ collectionView: UICollectionView) {
        collectionView.register(CardCell.self, bundle: .module)
    }

    public override func awakeFromNib() {
        super.awakeFromNib()
        cardName.font = .systemFont(ofSize: 20, weight: .bold)
        cardName.textColor = .systemGreen
    }

    public func setCell(viewModel: CardCell.ViewModel) {
        imageView.sd_setImage(with: URL(string: viewModel.imageURL)) { imageView, error, cacheType, url in
            print("calisti")
        }
        cardName.text = viewModel.cardName
    }
}


