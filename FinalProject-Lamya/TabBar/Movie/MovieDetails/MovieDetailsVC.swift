//
//  MovieDetailsVC.swift
//  FinalProject-Lamya
//
//  Created by lamia elhady on 14/12/2024.
//

import UIKit
import Cosmos

class MovieDetailsVC: UIViewController {
    
    @IBOutlet weak var moviePoster: UIImageView!
    @IBOutlet weak var movieNameLbl: UILabel!
    @IBOutlet weak var releaseDateLbl: UILabel!
    @IBOutlet weak var mediaTypeLbl: UILabel!
    @IBOutlet weak var censorshipLbl: UILabel!
    @IBOutlet weak var languageLbl: UILabel!
    @IBOutlet weak var ratingStackView: UIStackView!
    @IBOutlet weak var bookTicketButton: UIButton!
    @IBOutlet weak var storylineLbl: UILabel!
    @IBOutlet weak var desceriptionLbl: UILabel!
    @IBOutlet weak var seeMoreButton: UIButton!
    
    var isExpanded = false
    
    var shortText = "As the Avengers and their allies have continued to protect the world from threats too large for any one hero to handle..."

    var fullText = "As the Avengers and their allies have continued to protect the world from threats too large for any one hero to handle, a new danger has emerged from the cosmic shadows: Thanos orld from threats too larg  Avengers and their allies have continued to protect the worl Avengers and their allies have continued to protect the worlge for any one hero to handle, a new danger hage for any one hero to handle, a new danger ha any one hero orlge for any one hero to handle, a new danger hage for any one hero to handle, a new danger ha any one herorlge for any one hero to handle, a new danger hage for any one hero to handle, a new danger ha any one herto handle, a new danger has any one hero to handle, a new danger has any one hero to handle, a new danger has any one hero to handle, a new danger has  any one hero to handle, a new danger has any one hero to handle, a new danger has مشوغش"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
           desceriptionLbl.text = shortText
           seeMoreButton.setTitle("See more", for: .normal)
        
        bookTicketButton.layer.borderWidth = 1
        bookTicketButton.layer.borderColor = UIColor.gray.cgColor
        bookTicketButton.layer.cornerRadius = 6
        
        let reviewLabel = UILabel()
                reviewLabel.text = "Review ⭐ 4.1 (1,222)"
                reviewLabel.textColor = .white
                reviewLabel.font = UIFont.systemFont(ofSize: 14)
        
        
        let cosmosView = CosmosView()
                cosmosView.rating = 4.1
                cosmosView.settings.fillMode = .precise
                cosmosView.settings.filledColor = .yellow
                cosmosView.settings.emptyBorderColor = .gray
        
        ratingStackView.addArrangedSubview(reviewLabel)
                ratingStackView.addArrangedSubview(cosmosView)

        
        
        
        
    }

    @IBAction func bookTicketButton(_ sender: Any) {
    }
    
    @IBAction func seeMoreButton(_ sender: UIButton) {
        
        isExpanded.toggle()
            desceriptionLbl.text = isExpanded ? fullText : shortText
            sender.setTitle(isExpanded ? "See less" : "See more", for: .normal)
    }
    

}
