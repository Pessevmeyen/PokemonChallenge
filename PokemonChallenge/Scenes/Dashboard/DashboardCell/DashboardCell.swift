//
//  DashboardCell.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 7.10.2023.
//

import UIKit

class DashboardCell: UICollectionViewCell {
    @IBOutlet var imageView: UIImageView!
    @IBOutlet var cardName: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
    }

    func setCell(viewModel: DashboardCellViewModel) {
        imageView.image = viewModel.image
        cardName.text = viewModel.cardName
    }
}

struct DashboardCellViewModel {
    let image: UIImage
    let cardName: String

    init(image: UIImage, cardName: String) {
        self.image = image
        self.cardName = cardName
    }
}
