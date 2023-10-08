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
    func displayFilteredCards(viewModel: Dashboard.Filter.ViewModel)
    func displayCardDetails()
    func displayError(with message: String)
}

final class DashboardViewController: UIViewController {
    @IBOutlet var activityIndicator: UIActivityIndicatorView! {
        didSet {
            activityIndicator.hidesWhenStopped = true
        }
    }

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
    @IBOutlet var blurView: UIView!

    var interactor: DashboardBusinessLogic?
    var router: (DashboardRoutingLogic & DashboardDataPassing)?
    var viewModel: Dashboard.Filter.ViewModel?
    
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
        collectionView.setCollectionViewLayout(setGridLayout(), animated: true)
        addLongPressGesture(to: collectionView, target: self, action: #selector(handleLongPress))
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

    func setBlurryView() {
        blurView.isHidden = activityIndicator.isHidden
    }

    @objc func handleLongPress(gesture : UILongPressGestureRecognizer!) {
        if gesture.state != .began { return }
        let point = gesture.location(in: self.collectionView)
        guard let indexPath = collectionView.indexPathForItem(at: point),
              let item = viewModel?.items?[indexPath.row] else { return }
        let image = UIImage(systemName: "heart.fill")?.withRenderingMode(.alwaysOriginal).withTintColor(.systemRed)
        tabBarController?.tabBar.items?[1].image = image
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.tabBarController?.tabBar.items?[1].image = UIImage(systemName: "heart")
        }
        interactor?.favoriteCard(request: .init(item: item))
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
        guard searchText.count >= 2 else { return }
        activityIndicator.startAnimating()
        setBlurryView()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { [weak self] in
            guard let self else { return }
            interactor?.filterCards(request: .init(searchedHealth: searchText))
        }
    }

    func searchBar(_ searchBar: UISearchBar, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        let allowedCharacterSet = CharacterSet(charactersIn: "0123456789")
        let replacementStringCharacterSet = CharacterSet(charactersIn: text)
        return allowedCharacterSet.isSuperset(of: replacementStringCharacterSet)
    }
}

extension DashboardViewController: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel?.items?.count ?? 0
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: CardCell = collectionView.dequeueCell(indexPath: indexPath)
        guard let model = viewModel?.items?[indexPath.row] else { return UICollectionViewCell() }
        cell.setCell(viewModel: model)
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        interactor?.arrangeRoutable(request: .init(index: indexPath.row))
    }
}

extension DashboardViewController: DashboardDisplayLogic {
    func displayFilteredCards(viewModel: Dashboard.Filter.ViewModel) {
        self.viewModel = viewModel
        self.collectionView.reloadData()
        activityIndicator.stopAnimating()
        setBlurryView()
    }

    func displayCardDetails() {
        router?.routeToDetails()
    }

    func displayError(with message: String) {
        activityIndicator.stopAnimating()
        setBlurryView()
        showAlert(title: "Error", message: message)
    }
}
