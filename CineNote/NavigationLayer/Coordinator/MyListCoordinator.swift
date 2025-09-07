//
//  MyListCoordinator.swift
//  CineNote
//
//  Created by Александр Манжосов on 28.08.2025.
//

import UIKit

class MyListCoordinator: BaseCoordinator {
    private var launcher: CoordinatorLauncher!
    
    override func start() {
        let viewController = MyListViewController.instantiate()
        let viewModel = MyListViewModel()
        viewController.viewModel = viewModel
        viewController.title = "My list"
        viewController.tabBarItem = UITabBarItem(
            title: "MY LIST",
            image: UIImage(systemName: "bookmark.fill", withConfiguration: UIImage.SymbolConfiguration(scale: .medium)),
            tag: 1
        )
        
        launcher = CoordinatorLauncher(navigationController: navigationController, parent: self)
        
        viewModel.onDetail = { [weak self] in
            self?.launcher.launch(.detail)
        }

        rootViewController = viewController
        navigationController.pushViewController(viewController, animated: true)
    }
    
    deinit {
        print("MyListCoordinator")
    }
}
