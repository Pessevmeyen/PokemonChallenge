//
//  DashboardViewController.swift
//  PokemonChallenge
//
//  Created by Furkan MobBook on 6.10.2023.
//

import UIKit
import Extensions

protocol DashboardDisplayLogic: AnyObject {
    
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
            collectionView.registerCell(cellType: DashboardCell.self)
//            collectionView.register(
//                UINib(
//                    nibName: "DashboardCell",
//                    bundle: .main
//                ),
//                forCellWithReuseIdentifier: "DashboardCell"
//            )
        }
    }

    var interactor: DashboardBusinessLogic?
    var router: (DashboardRoutingLogic & DashboardDataPassing)?
    
    // MARK: Object lifecycle
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
        setup()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setup()
    }

    override func loadView() {
        super.loadView()
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setDismissKeyboard()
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

extension DashboardViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        // TODO: fetch card after search
    }
}

extension DashboardViewController: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 22
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(for: indexPath, cellType: DashboardCell.self)
//        guard let cell = collectionView.dequeueReusableCell(
//            withReuseIdentifier: "DashboardCell",
//            for: indexPath
//        ) as? DashboardCell else {
//            return UICollectionViewCell()
//        }
        cell.setCell(
            viewModel: .init(
                image: UIImage(systemName: "heart") ?? UIImage(),
                cardName: "Balpazar"
            )
        )
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        router?.routeToDetails()
    }
}

extension DashboardViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 10.0
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10.0
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {
        return CGSize(width: 100, height: 100)
    }
}

extension DashboardViewController: DashboardDisplayLogic {

}

extension UICollectionReusableView: ReusableCell { }

extension UICollectionView {

    final func registerCell<T: UICollectionViewCell>(cellType: T.Type){
        self.register(cellType.self, forCellWithReuseIdentifier: cellType.defaultIdentifier)
    }

    final func dequeueReusableCell<T: UICollectionViewCell>(for indexPath: IndexPath, cellType: T.Type) -> T {
        let bareCell = self.dequeueReusableCell(withReuseIdentifier: cellType.defaultIdentifier, for: indexPath)
        guard let cell = bareCell as? T else {
            fatalError(
                "Failed to dequeue a cell with identifier \(cellType.defaultIdentifier) matching type \(cellType.self)."
            )
        }
        return cell
    }
}

protocol ReusableCell: NSObjectProtocol {
    static var defaultIdentifier: String { get }
}

extension ReusableCell where Self: UICollectionReusableView {

    static var defaultIdentifier: String {
        return String(describing: self)
    }
}

extension ReusableCell where Self: UITableViewCell {

    static var defaultIdentifier: String {
        return String(describing: self)
    }
}
