//
//  CoordinotorLauncher.swift
//  CineNote
//
//  Created by Александр Манжосов on 03.09.2025.
//

import UIKit

enum CoordinatorType {
    case search
    case result
    case detail
}

class CoordinatorLauncher {
    private let navigationController: UINavigationController
    private weak var parent: BaseCoordinator?
    
    init(navigationController: UINavigationController, parent: BaseCoordinator) {
        self.navigationController = navigationController
        self.parent = parent
    }
    
    func launch(_ type: CoordinatorType) {
        let coordinator: BaseCoordinator
        
        switch type {
        case .search:
            coordinator = SearchCoordinator(navigationController: navigationController)
        case .result:
            coordinator = ResultCoordinator(navigationController: navigationController)
        case .detail:
            coordinator = DetailCoordinator(navigationController: navigationController)
        }
        
        coordinator.finishDelegate = parent
        parent?.addChild(coordinator)
        coordinator.start()
    }
}
