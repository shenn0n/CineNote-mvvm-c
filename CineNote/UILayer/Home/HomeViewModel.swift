//
//  HomeViewModel.swift
//  CineNote
//
//  Created by Александр Манжосов on 27.08.2025.
//

import Foundation

protocol HomeViewModelProtocol {
    var onSearch: (() -> Void)? { get set }
    
    func searchTapped()
    func resultTapped()
    func detailTapped()
}

class HomeViewModel: HomeViewModelProtocol {
    var onSearch: (() -> Void)?
    var onResult: (() -> Void)?
    var onDetail: (() -> Void)?
    
    func searchTapped() {
        onSearch?()
    }
    
    func resultTapped() {
        onResult?()
    }
    
    func detailTapped() {
        onDetail?()
    }
    
    deinit {
        print("HomeViewModel")
    }
}
