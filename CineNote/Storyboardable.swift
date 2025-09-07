//
//  Storyboardable.swift
//  CineNote
//
//  Created by Александр Манжосов on 27.08.2025.
//

import UIKit

protocol Storyboardable {
    static func instantiate () -> Self
}

extension Storyboardable where Self: UIViewController {
    static func instantiate () -> Self {
        let id = String(describing: self)
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        
        return storyboard.instantiateViewController(withIdentifier: id) as! Self
    }
}
