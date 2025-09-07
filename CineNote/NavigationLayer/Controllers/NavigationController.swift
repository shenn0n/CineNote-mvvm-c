//
//  NavigationController.swift
//  CineNote
//
//  Created by Александр Манжосов on 04.09.2025.
//

import UIKit

class NavigationController: UINavigationController {
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground() // фон без прозрачности
        appearance.backgroundColor = .AppColors.bottom   // цвет бара
        appearance.titleTextAttributes = [.foregroundColor: UIColor.AppColors.yellow] // цвет заголовка
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.AppColors.yellow]
        
        navigationBar.standardAppearance = appearance
        navigationBar.scrollEdgeAppearance = appearance
        navigationBar.compactAppearance = appearance
        navigationBar.tintColor = .AppColors.yellow // цвет кнопок
        
        // включаем большие заголовки
        navigationBar.prefersLargeTitles = true
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        // статус бар белый
        return .lightContent
    }
}
