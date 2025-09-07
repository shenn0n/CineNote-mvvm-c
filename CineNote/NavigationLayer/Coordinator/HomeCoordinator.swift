//
//  HomeCoordinator.swift
//  CineNote
//
//  Created by Александр Манжосов on 27.08.2025.
//

import UIKit

class HomeCoordinator: BaseCoordinator {
    private var launcher: CoordinatorLauncher!
    
    override func start() {
        let viewController = HomeViewController.instantiate()
        viewController.title = "CineNote"
        let viewModel = HomeViewModel()
        viewController.viewModel = viewModel
        viewController.tabBarItem = UITabBarItem(
            title: "HOME",
            image: UIImage(systemName: "house.fill", withConfiguration: UIImage.SymbolConfiguration(scale: .medium)),
            tag: 0
        )
        let backItem = UIBarButtonItem()
        backItem.title = "Home"
        viewController.navigationItem.backBarButtonItem = backItem
        
        launcher = CoordinatorLauncher(navigationController: navigationController, parent: self)
        
        viewModel.onSearch = { [weak self] in
            self?.launcher.launch(.search)
        }
        
        viewModel.onResult = { [weak self] in
            self?.launcher.launch(.result)
        }
        
        viewModel.onDetail = { [weak self] in
            self?.launcher.launch(.detail)
        }

        rootViewController = viewController
        
        // чтобы заголовок был большим приходится set вместо push
        navigationController.setViewControllers([viewController], animated: false)
    }
    
    deinit {
        print("HomeCoordinator")
    }
}
