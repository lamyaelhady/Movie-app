//
//  LoginVC.swift
//  FinalProject-Lamya
//
//  Created by lamia elhady on 08/12/2024.
//

import UIKit
import FirebaseAuth
import FirebaseCore
import GoogleSignIn

class LoginVC: UIViewController {

    @IBOutlet weak var loginLbl: UILabel!
    @IBOutlet weak var emailTxtFeild: UITextField!
    @IBOutlet weak var passwordTxtFeild: UITextField!
    @IBOutlet weak var confirmButton: UIButton!
    @IBOutlet weak var appleButton: UIButton!
    @IBOutlet weak var googleButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
 
        let textFeilds = [emailTxtFeild , passwordTxtFeild]
    
            for textFeild in textFeilds {
                let buttomLine = CALayer()
                buttomLine.frame = CGRect(x: 0.0, y: textFeild!.frame.height - 1, width: textFeild!.frame.width, height: 1.0)
                buttomLine.backgroundColor = UIColor.gray.cgColor
                textFeild?.borderStyle = .none
                textFeild?.layer.addSublayer(buttomLine)
            }
        let buttons = [confirmButton,appleButton,googleButton]
        
        for button in buttons {
            button?.layer.cornerRadius = 22
        }
        }
        
    


    @IBAction func confirmButton(_ sender: Any) {
        guard let email = emailTxtFeild.text, !email.isEmpty else {
            print("Please enter your email !!")
            return}
        guard let password = passwordTxtFeild.text, !password.isEmpty else {
            print("Please enter your password !!")
            return}
        
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] authData, error in
            
            if let error {
                print("Error",error.localizedDescription)
            }
            if let authData {
                self?.push(TabBarController())
                print("Success Login", authData.user)
            }
           
        }
        
    }
    
    @IBAction func appleButton(_ sender: Any) {
    }
    
    @IBAction func googleButton(_ sender: Any) {
        
        guard let clientID = FirebaseApp.app()?.options.clientID else {return}
        let configuration = GIDConfiguration(clientID: clientID)
        
        GIDSignIn.sharedInstance.signIn(with: configuration, presenting: self)
        {error ,success in
          if let error  {
                print("ERROR",error)
            }
            if let success {
                print("SUCCESSFUL ACCESS",success)
            }
        }
        
        
    }
}
