//
//  AppCoordinator.swift
//  CineNote
//
//  Created by Александр Манжосов on 27.08.2025.
//

import UIKit

class AppCoordinator: BaseCoordinator {
    private var tabBarController: UITabBarController!
    
    override func start() {
        setupTabBar()
    }
    
    func rootViewController() -> UIViewController {
        return tabBarController
    }
}

extension AppCoordinator {
    private func setupTabBar() {
        // Home flow
        let homeNavigationController = NavigationController()
        let homeCoordinator = HomeCoordinator(navigationController: homeNavigationController)
        homeNavigationController.delegate = homeCoordinator
        homeCoordinator.finishDelegate = self
        addChild(homeCoordinator)
        homeCoordinator.start()
        
        
        // MyList flow
        let myListNavigationController = NavigationController()
        let myListCoordinator = MyListCoordinator(navigationController: myListNavigationController)
        myListNavigationController.delegate = myListCoordinator
        myListCoordinator.finishDelegate = self
        addChild(myListCoordinator)
        myListCoordinator.start()
        
        tabBarController = TabBarController()
        tabBarController.viewControllers = [homeNavigationController, myListNavigationController]
    }
}

