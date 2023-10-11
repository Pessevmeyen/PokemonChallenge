//
//  CardDetailsViewController.swift
//  Pokemon
//
//  Created by Furkan Erucar on 6.10.2023.
//

import UIKit
import Kingfisher

protocol CardDetailsDisplayLogic: AnyObject {
    func displayUIElements(viewModel: CardDetails.Fetch.ViewModel)
}

final class CardDetailsViewController: UIViewController {

    @IBOutlet var stackView: UIStackView!

    lazy var imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.setContentHuggingPriority(.defaultLow, for: .vertical)
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        return imageView
    }()

    lazy var artistName: UILabel = setLabel()

    lazy var pokemonName: UILabel = setLabel()
    
    lazy var textStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 4
        stackView.addArrangedSubview(artistName)
        stackView.addArrangedSubview(pokemonName)
        stackView.heightAnchor.constraint(equalToConstant: 40).isActive = true
        return stackView
    }()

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

    override func viewDidLoad() {
        super.viewDidLoad()
        interactor?.fetchUIElements()
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        guard traitCollection.verticalSizeClass != previousTraitCollection?.verticalSizeClass else {
            return
        }
        adjustLayout(for: traitCollection)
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

    func setLabel() -> UILabel {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .bold)
        label.textColor = .systemGreen
        label.textAlignment = .center
        return label
    }
}

extension CardDetailsViewController {
    func adjustLayout(for traitCollection: UITraitCollection) {
        if traitCollection.verticalSizeClass == .compact {
            stackView.axis = .horizontal
            stackView.distribution = .fillEqually
            stackView.alignment = .center
            imageView.setContentHuggingPriority(.defaultHigh, for: .horizontal)
            imageView.contentMode = .scaleAspectFit
            imageView.clipsToBounds = true
            stackView.layoutIfNeeded()
        } else {
            stackView.axis = .vertical
            stackView.distribution = .fill
            stackView.alignment = .center
            imageView.setContentHuggingPriority(.defaultLow, for: .vertical)
            imageView.contentMode = .scaleAspectFit
            imageView.clipsToBounds = true
            stackView.layoutIfNeeded()
        }
    }
}

extension CardDetailsViewController: CardDetailsDisplayLogic {
    func displayUIElements(viewModel: CardDetails.Fetch.ViewModel) {
        stackView.addArrangedSubview(imageView)
        stackView.addArrangedSubview(textStackView)
        stackView.layoutIfNeeded()
        
        imageView.kf.setImage(with: URL(string: viewModel.imageURL))
        artistName.text = viewModel.artistName
        pokemonName.text = viewModel.pokemonName
    }
}
