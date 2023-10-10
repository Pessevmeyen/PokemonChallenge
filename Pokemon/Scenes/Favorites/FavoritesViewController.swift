//
//  FavoritesViewController.swift
//  Pokemon
//
//  Created by Furkan Erucar on 6.10.2023.
//

import UIKit
import Components

protocol FavoritesDisplayLogic: AnyObject {
    func displayFavoritedCards(viewModel: Favorites.FavoritedCards.ViewModel)
    func displayCardDetails()
}

final class FavoritesViewController: UIViewController {
    
    @IBOutlet var collectionView: CardsCollectionView! {
        didSet {
            collectionView.cardsCollectionViewDelegate = self
        }
    }

    var interactor: FavoritesBusinessLogic?
    var router: (FavoritesRoutingLogic & FavoritesDataPassing)?
    var viewModel: Favorites.FavoritedCards.ViewModel?
    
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
        view.backgroundColor = .white
        addLongPressGesture(to: collectionView, target: self, action: #selector(handleLongPress))
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        interactor?.fetchFavoritedCards()
    }
    
    // MARK: Setup
    
    private func setup() {
        let viewController = self
        let interactor = FavoritesInteractor()
        let presenter = FavoritesPresenter()
        let router = FavoritesRouter()
        viewController.interactor = interactor
        viewController.router = router
        interactor.presenter = presenter
        presenter.viewController = viewController
        router.viewController = viewController
        router.dataStore = interactor
    }

    @objc func handleLongPress(gesture : UILongPressGestureRecognizer!) {
        if gesture.state != .began { return }
        let point = gesture.location(in: self.collectionView)
        guard let indexPath = collectionView.indexPathForItem(at: point) else { return }
        interactor?.unFavoriteCard(request: .init(index: indexPath.row))
    }

    func setAlert() {
        showAlert(title: "Successfully Unfavorited", message: "The Card successfully removed from favorites")
    }
}

extension FavoritesViewController: CardsCollectionViewDelegate {
    func didSelectItemAt(_ collectionView: UICollectionView, at indexPath: IndexPath) {
        interactor?.arrangeRoutable(request: .init(index: indexPath.row))
    }
}

extension FavoritesViewController: FavoritesDisplayLogic {
    func displayFavoritedCards(viewModel: Favorites.FavoritedCards.ViewModel) {
        viewModel.isUnFavorited ? setAlert() : ()
        self.viewModel = viewModel
        collectionView.viewModel = viewModel.items
        UIView.animate(withDuration: 0.5) { [weak self] in
            guard let self else { return }
            collectionView.reloadData()
        }
    }

    func displayCardDetails() {
        router?.routeToDetails()
    }
}
