//
//  SearchCoordinator.swift
//  CineNote
//
//  Created by Александр Манжосов on 27.08.2025.
//

import UIKit

class SearchCoordinator: BaseCoordinator {
    private var launcher: CoordinatorLauncher!
    
    override func start() {
        let viewController = SearchViewController.instantiate()
        viewController.title = "Search"
        let viewModel = SearchViewModel()
        viewController.viewModel = viewModel
        
        launcher = CoordinatorLauncher(navigationController: navigationController, parent: self)
        
        viewModel.onResult = { [weak self] in
            self?.launcher.launch(.result)
        }
        
        viewModel.onDetail = { [weak self] in
            self?.launcher.launch(.detail)
        }
        
        rootViewController = viewController
        navigationController.pushViewController(viewController, animated: true)
    }
    
    deinit {
        print("SearchCoordinator")
    }
}
