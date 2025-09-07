//
//  SearchViewController.swift
//  CineNote
//
//  Created by Александр Манжосов on 27.08.2025.
//

import UIKit

class SearchViewController: UIViewController, Storyboardable {
    var viewModel: SearchViewModelProtocol!

    override func viewDidLoad() {
        super.viewDidLoad()
        //title = "Search"
        setupNavigationItem()
    }
    
    private func setupNavigationItem() {
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Result",
            style: .plain,
            target: self,
            action: #selector(resultButtonTapped)
        )
    }
    
    @objc private func resultButtonTapped() {
        viewModel.resultTapped()
    }
    
    @IBAction func toDetailButtonTapped(_ sender: UIButton) {
        viewModel.detailTapped()
    }

    deinit {
        print("SearchViewController")
    }
}
