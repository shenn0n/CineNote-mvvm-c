//
//  HomeMovieTableViewCell.swift
//  CineNote
//
//  Created by Александр Манжосов on 05.09.2025.
//

import UIKit

class HomeMovieTableViewCell: UITableViewCell {
    //@IBOutlet var categoryTitleLabel: UILabel!
    @IBOutlet var movieCollectionView: UICollectionView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        movieCollectionView.delegate = self
        movieCollectionView.dataSource = self
        movieCollectionView.backgroundColor = .clear
        //categoryTitleLabel.textColor = .white
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

extension HomeMovieTableViewCell: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 5
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "HomeMovieCollectionViewCell", for: indexPath) as! HomeMovieCollectionViewCell
        return cell
    }
    
}

extension HomeMovieTableViewCell: UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let height = collectionView.bounds.height
        let width = height * 2 / 3
        return CGSize(width: width, height: height)
    }
}
