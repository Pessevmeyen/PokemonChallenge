//
//  CardCellViewModel.swift
//  
//
//  Created by Furkan MobBook on 7.10.2023.
//

import Foundation
import UIKit

public extension CardCell {
    struct ViewModel {
        public let imageURL: String
        public let cardName: String

        public init(imageURL: String, cardName: String) {
            self.imageURL = imageURL
            self.cardName = cardName
        }
    }
}
