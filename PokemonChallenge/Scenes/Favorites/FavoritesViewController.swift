//
//  FavoritesViewController.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import UIKit
import Components

protocol FavoritesDisplayLogic: AnyObject {
    func displayFavoritedCards(viewModel: Favorites.FavoritedCards.ViewModel)
    func displayCardDetails()
}

final class FavoritesViewController: UIViewController {
    
    @IBOutlet var collectionView: UICollectionView! {
        didSet {
            collectionView.delegate = self
            collectionView.dataSource = self
            CardCell.registerCell(collectionView.self)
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
        collectionView.setCollectionViewLayout(setGridLayout(), animated: true)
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

    private func setGridLayout() -> UICollectionViewFlowLayout {
        let gridLayout = UICollectionViewFlowLayout()
        gridLayout.scrollDirection = .vertical
        gridLayout.itemSize = CGSize(width: (view.frame.size.width / 3) + 29, height: (view.frame.size.height / 3))
        gridLayout.minimumLineSpacing = 5
        gridLayout.minimumInteritemSpacing = 1
        collectionView.setCollectionViewLayout(gridLayout, animated: true)
        return gridLayout
    }

    @objc func handleLongPress(gesture : UILongPressGestureRecognizer!) {
        if gesture.state != .began { return }
        let point = gesture.location(in: self.collectionView)
        guard let indexPath = collectionView.indexPathForItem(at: point) else { return }
        interactor?.unFavoriteCard(request: .init(index: indexPath.row))
    }
}

extension FavoritesViewController: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel?.items.count ?? 0
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: CardCell = collectionView.dequeueCell(indexPath: indexPath)
        guard let model = viewModel?.items[indexPath.row] else { return UICollectionViewCell() }
        cell.setCell(viewModel: model)
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        interactor?.arrangeRoutable(request: .init(index: indexPath.row))
    }
}

extension FavoritesViewController: FavoritesDisplayLogic {
    func displayFavoritedCards(viewModel: Favorites.FavoritedCards.ViewModel) {
        self.viewModel = viewModel
        UIView.animate(withDuration: 0.5) { [weak self] in
            guard let self else { return }
            collectionView.reloadData()
        }
    }

    func displayCardDetails() {
        router?.routeToDetails()
    }
}
