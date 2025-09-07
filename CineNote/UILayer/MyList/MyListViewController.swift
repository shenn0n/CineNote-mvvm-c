//
//  MyListViewController.swift
//  CineNote
//
//  Created by Александр Манжосов on 27.08.2025.
//

import UIKit

class MyListViewController: UIViewController, Storyboardable {
    var viewModel: MyListViewModelProtocol!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //title = "MyLisT"
    }
    
    @IBAction func toDetailButtonTapped(_ sender: UIButton) {
        viewModel.detailTapped()
    }
    
    deinit {
        print("MyListViewController")
    }
}
