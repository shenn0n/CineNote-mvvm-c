//
//  ResultCoordinator.swift
//  CineNote
//
//  Created by Александр Манжосов on 27.08.2025.
//

import UIKit

class ResultCoordinator: BaseCoordinator {
    private var launcher: CoordinatorLauncher!
    
    override func start() {
        let viewController = ResultViewController.instantiate()
        let viewModel = ResultViewModel()
        viewController.viewModel = viewModel
        
        launcher = CoordinatorLauncher(navigationController: navigationController, parent: self)
        
        viewModel.onDetail = { [weak self] in
            self?.launcher.launch(.detail)
        }
        
        rootViewController = viewController
        navigationController.pushViewController(viewController, animated: true)
    }
    
    deinit {
        print("ResultCoordinator")
    }
}
