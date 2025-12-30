//
//  HomeCollectionViewCell.swift
//  FinalProject-Lamya
//
//  Created by lamia elhady on 25/12/2024.
//

import UIKit

///CELL FOR HOME,SEARCH,COMINGSOON

class HomeCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var movieImage: UIImageView!
    @IBOutlet weak var movieNameLabel: UILabel!
    @IBOutlet weak var showTypeLabel: UILabel!
    @IBOutlet weak var releaseDateLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}
