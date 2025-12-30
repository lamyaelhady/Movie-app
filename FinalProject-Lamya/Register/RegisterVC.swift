//
//  RegisterVC.swift
//  FinalProject-Lamya
//
//  Created by lamia elhady on 09/12/2024.
//

import UIKit
import FirebaseCore
import FirebaseAuth
import GoogleSignIn


class RegisterVC: UIViewController {

    @IBOutlet weak var registerLbl: UILabel!
    @IBOutlet weak var nameTxtFeild: UITextField!
    @IBOutlet weak var genderTxtFeild: UITextField!
    @IBOutlet weak var countryTxtFeild: UITextField!
    @IBOutlet weak var emailTxtFeild: UITextField!
    @IBOutlet weak var passwordTxtFeild: UITextField!
    @IBOutlet weak var confirmPasswordTxtFeild: UITextField!
    @IBOutlet weak var confirmButton: UIButton!
    @IBOutlet weak var appleButton: UIButton!
    @IBOutlet weak var googleButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let textFeilds = [nameTxtFeild,genderTxtFeild,countryTxtFeild,emailTxtFeild,passwordTxtFeild,confirmPasswordTxtFeild]
        
        for textFeild in textFeilds {
            
            let buttomLine = CALayer()
            buttomLine.frame = CGRect(x: 0.0, y: textFeild!.frame.height - 1, width: textFeild!.frame.width, height: 1)
            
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
           print("please enter your email!")
            return }
        guard let password = passwordTxtFeild.text, !password.isEmpty else {
            print("please enter your password first!")
            return
        }
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] authData , error in
            if let error{
                print("ERROR",error.localizedDescription)
            }
            if let authData {
                self?.push(TabBarController())
                print("Success Register",authData.user)
            }
            }
    }
    @IBAction func AppleButton(_ sender: Any) {
    }
    @IBAction func googleButton(_ sender: Any) {
        //user id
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
    
    


