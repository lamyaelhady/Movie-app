//
//  MovieVC.swift
//  FinalProject-Lamya
//
//  Created by lamia elhady on 14/12/2024.
//

import UIKit

class MovieVC: UIViewController {
    
    @IBOutlet weak var segmentedControl: UISegmentedControl!
    @IBOutlet weak var availableMoviesCollectionView: UICollectionView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let firstSegmentAttributes:[NSAttributedString.Key: Any] = [.font: UIFont.boldSystemFont(ofSize: 18), .foregroundColor: UIColor.black]
        segmentedControl.setTitleTextAttributes(firstSegmentAttributes, for: .selected)
        
        let secondSegmentAttributes:[NSAttributedString.Key:Any] = [.font:UIFont.boldSystemFont(ofSize: 18),.foregroundColor: UIColor.lightGray]
        segmentedControl.setTitleTextAttributes(secondSegmentAttributes, for: .normal)
        

    }


    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
