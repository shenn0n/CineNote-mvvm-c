//
//  SearchViewModel.swift
//  CineNote
//
//  Created by Александр Манжосов on 27.08.2025.
//

import Foundation

protocol SearchViewModelProtocol {
    var onResult: (() -> Void)? { get set }
    var onDetail: (() -> Void)? { get set }
    
    func resultTapped()
    func detailTapped()
}

class SearchViewModel: SearchViewModelProtocol {
    var onResult: (() -> Void)?
    var onDetail: (() -> Void)?
    
    func resultTapped() {
        onResult?()
    }
    
    func detailTapped() {
        onDetail?()
    }
    
    deinit {
       
        print("SearchViewModel")
    }
}
