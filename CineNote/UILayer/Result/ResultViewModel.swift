//
//  ResultViewModel.swift
//  CineNote
//
//  Created by Александр Манжосов on 27.08.2025.
//

import Foundation

protocol ResultViewModelProtocol {
    var onDetail: (() -> Void)? { get set }
    
    func detailTapped()
}

class ResultViewModel: ResultViewModelProtocol {
    var onDetail: (() -> Void)?
 
    func detailTapped() {
        onDetail?()
    }
    
    deinit {
        print("ResultViewModel")
    }
}
