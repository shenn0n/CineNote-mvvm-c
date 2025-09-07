//
//  BaseCoordinator.swift
//  CineNote
//
//  Created by Александр Манжосов on 27.08.2025.
//

import UIKit

class BaseCoordinator: NSObject, Coordinator {
    var navigationController: UINavigationController
    var childCoordinators: [Coordinator] = []
    weak var finishDelegate: CoordinatorFinishDelegate?
    weak var rootViewController: UIViewController?
    
    private var previousViewControllers: [UIViewController] = []

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
        super.init()
    }

    func start() {
        // Переопределяется в потомках
    }

    func finish() {
        // Завершаем всех детей
        childCoordinators.forEach { $0.finish() }
        childCoordinators.removeAll()
        // Сообщаем родителю
        finishDelegate?.coordinatorDidFinish(childCoordinator: self)
        print("♻️ Finished \(type(of: self))")
    }
}

extension BaseCoordinator {
    func addChild(_ coordinator: Coordinator) {
        childCoordinators.append(coordinator)
    }

    func removeChild(_ coordinator: Coordinator) {
        childCoordinators.removeAll { $0 === coordinator }
    }
    
    // Рекурсивный поиск координатора по rootViewController
    func findCoordinatorAndParent(for vc: UIViewController, in parent: Coordinator) -> (parent: Coordinator, coordinator: Coordinator)? {
        for child in parent.childCoordinators {
            if child.rootViewController === vc {
                return (parent, child)
            }
            if let found = findCoordinatorAndParent(for: vc, in: child) {
                return found
            }
        }
        return nil
    }
}

extension BaseCoordinator: UINavigationControllerDelegate {
    func navigationController(_ navigationController: UINavigationController,
                              didShow viewController: UIViewController,
                              animated: Bool) {
        
        let currentStack = navigationController.viewControllers
        
        // Какие VC исчезли (в предыдущем стеке, но нет в текущем)
        let removed = previousViewControllers.filter { prevVC in
            !currentStack.contains(where: { $0 === prevVC })
        }
        // Для каждого исчезнувшего VC ищем и удаляем соответствующий координатор
        for removedVC in removed {
            if let (parent, coord) = findCoordinatorAndParent(for: removedVC, in: self) {
                // Завершаем координатор и удаляем из массива детей родителя
                coord.finish()
                parent.childCoordinators.removeAll { $0 === coord }
            }
        }
        // Сохраняем текущий стек как 'предыдущий' для следующего события
        previousViewControllers = currentStack
    }
}

extension BaseCoordinator: CoordinatorFinishDelegate {
    func coordinatorDidFinish(childCoordinator: Coordinator) {
        removeChild(childCoordinator)
    }
}

