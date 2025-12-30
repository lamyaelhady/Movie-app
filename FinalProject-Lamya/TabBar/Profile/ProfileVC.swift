//
//  ProfileVC.swift
//  FinalProject-Lamya
//
//  Created by lamia elhady on 14/12/2024.
//

import UIKit
import FirebaseAuth

class ProfileVC: UIViewController {
    @IBOutlet weak var profileImage: UIImageView!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var userMailLabel: UILabel!
    @IBOutlet weak var editProfileButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
    }
    
    
    @IBAction func homeButton(_ sender: Any) {
    }
    
    @IBAction func myTicketButton(_ sender: Any) {
    }
    
    @IBAction func changeLanguageButton(_ sender: Any) {
    }
    
    @IBAction func logoutButton(_ sender: Any) {
        
        do {
            try Auth.auth().signOut()
            navigationController?.popToRootViewController(animated: true)
            print("You logged out Successfully")
            
        }catch let error {
            print("ERROR",error.localizedDescription)
        }
        
    }
}
