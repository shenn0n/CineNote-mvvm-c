//
//  DetailViewController.swift
//  CineNote
//
//  Created by Александр Манжосов on 27.08.2025.
//

import UIKit

class DetailViewController: UIViewController, Storyboardable {
    var viewModel: DetailViewModelProtocol!

    override func viewDidLoad() {
        super.viewDidLoad()
        //title = "Detail"
    }
    
    deinit {
        print("DetailViewController")
    }
}
