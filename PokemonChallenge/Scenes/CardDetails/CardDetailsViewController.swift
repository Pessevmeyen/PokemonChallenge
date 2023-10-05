//
//  CardDetailsViewController.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import UIKit

protocol CardDetailsDisplayLogic: AnyObject {
    
}

final class CardDetailsViewController: UIViewController {
    
    var interactor: CardDetailsBusinessLogic?
    var router: (CardDetailsRoutingLogic & CardDetailsDataPassing)?
    
    // MARK: Object lifecycle
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
        setup()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setup()
    }
    
    // MARK: Setup
    
    private func setup() {
        let viewController = self
        let interactor = CardDetailsInteractor()
        let presenter = CardDetailsPresenter()
        let router = CardDetailsRouter()
        viewController.interactor = interactor
        viewController.router = router
        interactor.presenter = presenter
        presenter.viewController = viewController
        router.viewController = viewController
        router.dataStore = interactor
    }
}

extension CardDetailsViewController: CardDetailsDisplayLogic {
    
}
