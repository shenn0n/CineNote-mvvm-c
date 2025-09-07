//
//  DetailCoordinator.swift
//  CineNote
//
//  Created by Александр Манжосов on 28.08.2025.
//

import UIKit

class DetailCoordinator: BaseCoordinator {
    
    
    override func start() {
        let viewController = DetailViewController.instantiate()
        let viewModel = DetailViewModel()
        viewController.viewModel = viewModel

        rootViewController = viewController
        navigationController.pushViewController(viewController, animated: true)
    }
    
    deinit {
        print("DetailCoordinator")
    }
}
