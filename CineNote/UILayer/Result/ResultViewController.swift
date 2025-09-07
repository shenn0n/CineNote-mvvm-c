//
//  ResultViewController.swift
//  CineNote
//
//  Created by Александр Манжосов on 27.08.2025.
//

import UIKit

class ResultViewController: UIViewController, Storyboardable {
    var viewModel: ResultViewModelProtocol!
    
    override func viewDidLoad() {
        //title = "Result"
        super.viewDidLoad()
    }
    
    @IBAction func toDetailButtonTapped(_ sender: UIButton) {
        viewModel.detailTapped()
    }
    
    deinit {
        print("ResultViewController")
    }
}
