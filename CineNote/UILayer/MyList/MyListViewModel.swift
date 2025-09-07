//
//  MyListViewModel.swift
//  CineNote
//
//  Created by Александр Манжосов on 27.08.2025.
//

import Foundation

protocol MyListViewModelProtocol {
    var onDetail: (() -> Void)? { get set }
    
    func detailTapped()
}

class MyListViewModel: MyListViewModelProtocol {
    var onDetail: (() -> Void)?
 
    func detailTapped() {
        onDetail?()
    }
    
    deinit {
        print("MyListViewModel")
    }
}


