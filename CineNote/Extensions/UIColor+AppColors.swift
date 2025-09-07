//
//  UIColor+AppColors.swift
//  CineNote
//
//  Created by Александр Манжосов on 04.09.2025.
//

import UIKit

extension UIColor {
    enum AppColors {
        static var bottom: UIColor { UIColor(named: "bottom") ?? .darkGray }
        static var cell: UIColor { UIColor(named: "cell") ?? .darkGray }
        static var letters: UIColor { UIColor(named: "letters") ?? .darkGray }
        static var numbers: UIColor { UIColor(named: "numbers") ?? .darkGray }
        static var red: UIColor { UIColor(named: "red") ?? .darkGray }
        static var top: UIColor { UIColor(named: "top") ?? .darkGray }
        static var yellow: UIColor { UIColor(named: "yellow") ?? .darkGray }
    }
}
