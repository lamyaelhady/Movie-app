//
//  TicketsCell.swift
//  FinalProject-Lamya
//
//  Created by lamia elhady on 25/12/2024.
//

import UIKit

class TicketsCell: UITableViewCell {
    @IBOutlet weak var movieImage: UIImageView!
    @IBOutlet weak var movieName: UILabel!
    @IBOutlet weak var movieReleaseTimeLabel: UILabel!
    @IBOutlet weak var movieLocationLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
