//
//  Coordinator.swift
//  CineNote
//
//  Created by Александр Манжосов on 27.08.2025.
//
// пока такой вариант

import UIKit

// Делегат для уведомления о завершении
protocol CoordinatorFinishDelegate: AnyObject {
    func coordinatorDidFinish(childCoordinator: Coordinator)
}

// Протокол координатора
protocol Coordinator: AnyObject {
    var navigationController: UINavigationController { get set }
    var childCoordinators: [Coordinator] { get set }
    var finishDelegate: CoordinatorFinishDelegate? { get set }
    var rootViewController: UIViewController? { get set }
    
    func start()
    func finish()
    
}
