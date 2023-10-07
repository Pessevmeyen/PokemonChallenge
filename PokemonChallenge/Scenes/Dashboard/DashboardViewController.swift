//
//  DashboardViewController.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import UIKit
import Extensions
import Components

protocol DashboardDisplayLogic: AnyObject {
    func displayCards(viewModel: Dashboard.Cards.ViewModel)
    func displayFilteredCards(viewModel: Dashboard.Filter.ViewModel)
    func displayCardDetails()
}

final class DashboardViewController: UIViewController {
    @IBOutlet var searchBar: UISearchBar! {
        didSet {
            searchBar.delegate = self
            searchBar.placeholder = "Search Health Point"
        }
    }

    @IBOutlet var collectionView: UICollectionView! {
        didSet {
            collectionView.delegate = self
            collectionView.dataSource = self
            CardCell.registerCell(collectionView.self)
        }
    }

    var interactor: DashboardBusinessLogic?
    var router: (DashboardRoutingLogic & DashboardDataPassing)?
    var viewModel: Dashboard.Cards.ViewModel?
    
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
        setDismissKeyboard()
        interactor?.fetchCards()
        collectionView.setCollectionViewLayout(setGridLayout(), animated: true)
    }
    
    // MARK: Setup
    
    private func setup() {
        let viewController = self
        let interactor = DashboardInteractor()
        let presenter = DashboardPresenter()
        let router = DashboardRouter()
        viewController.interactor = interactor
        viewController.router = router
        interactor.presenter = presenter
        presenter.viewController = viewController
        router.viewController = viewController
        router.dataStore = interactor
    }
}

extension DashboardViewController {
    private func setGridLayout() -> UICollectionViewFlowLayout {
        let gridLayout = UICollectionViewFlowLayout()
        gridLayout.scrollDirection = .vertical
        gridLayout.itemSize = CGSize(width: (view.frame.size.width / 3) + 29, height: (view.frame.size.height / 3))
        gridLayout.minimumLineSpacing = 5
        gridLayout.minimumInteritemSpacing = 1
        collectionView.setCollectionViewLayout(gridLayout, animated: true)
        return gridLayout
    }
}

extension DashboardViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        interactor?.filterCards(request: .init(searchedHealth: searchText))
    }

    func searchBar(_ searchBar: UISearchBar, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        let allowedCharacterSet = CharacterSet(charactersIn: "0123456789")
        let replacementStringCharacterSet = CharacterSet(charactersIn: text)
        return allowedCharacterSet.isSuperset(of: replacementStringCharacterSet)
    }
}

extension DashboardViewController: UICollectionViewDelegate, UICollectionViewDataSource {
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

extension DashboardViewController: DashboardDisplayLogic {
    func displayCards(viewModel: Dashboard.Cards.ViewModel) {
        self.viewModel = viewModel
        collectionView.reloadData()
    }

    func displayFilteredCards(viewModel: Dashboard.Filter.ViewModel) {
        self.viewModel?.items = viewModel.items
        collectionView.reloadData()
    }

    func displayCardDetails() {
        router?.routeToDetails()
    }
}
