//
//  OnboardingVC.swift
//  FinalProject-Lamya
//
//  Created by lamia elhady on 27/11/2024.
//

import UIKit



class OnboardingVC: UIViewController , UICollectionViewDelegate , UICollectionViewDataSource , UICollectionViewDelegateFlowLayout {
    
    
    @IBOutlet weak var onboardingCollectionView: UICollectionView!
    @IBOutlet weak var welcomeLabel: UILabel!
    @IBOutlet weak var pageControl: UIPageControl!
    @IBOutlet weak var loginButton: UIButton!
    @IBOutlet weak var registerButton: UIButton!
    @IBOutlet weak var languageSelectionView: UIView!
    @IBOutlet weak var arabicRadioButton: UIButton!
    @IBOutlet weak var englishRadioButton: UIButton!
    @IBOutlet weak var confirmButton: UIButton!
    
    var selectedLanguage: String?
    var timer: Timer?
    var currentIndex = 0
    
    var images = [UIImage(named: "Avengers"),
                  UIImage(named: "Avatar"),
                  UIImage(named: "ChampionsOfTheGalaxy")]

    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        onboardingCollectionView.delegate = self
        onboardingCollectionView.dataSource = self
        
        let nib = UINib(nibName: OnboardingCollectionViewCell.id, bundle: nil)
        onboardingCollectionView.register(nib, forCellWithReuseIdentifier: OnboardingCollectionViewCell.id)
        
        pageControl.numberOfPages = images.count
        pageControl.currentPage = 0
        
        loginButton.layer.cornerRadius = 20
        registerButton.layer.borderColor = UIColor.lightGray.cgColor
        registerButton.layer.borderWidth = 1
        registerButton.layer.cornerRadius = 20

        startTimer()
        
        languageSelectionView.isHidden = true
      
       
        
       
        
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        images.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = onboardingCollectionView.dequeueReusableCell(withReuseIdentifier: OnboardingCollectionViewCell.id, for: indexPath)as!OnboardingCollectionViewCell
     
        cell.movieImage.image =  images[indexPath.row]
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
         return onboardingCollectionView.frame.size
       
        }
    
    func startTimer(){
        timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(scrollToNextImage), userInfo: nil, repeats: true)
    }
    func stopTimer(){
        timer?.invalidate()
        timer = nil
    }
    @objc func scrollToNextImage(){
        if currentIndex < images.count - 1 {
            currentIndex += 1
        }else{
            currentIndex = 0
        }
        onboardingCollectionView.scrollToItem(at: IndexPath(item: currentIndex, section: 0), at: .centeredHorizontally, animated: true)
    }


   
    
    
    @IBAction func chooseLanguageButton(_ sender: Any) {
        
    //TO SHOW THE LANGUAGE SELECTION VIEW
       languageSelectionView.isHidden = false
   
    //TO MAKE SURE THAT IT WOULD APPEAR
        self.view.bringSubviewToFront(languageSelectionView)
        
    
    }
        
    
    
    @IBAction func pageControl(_ sender: UIPageControl) {
        
        currentIndex = sender.currentPage
        onboardingCollectionView.scrollToItem(at: IndexPath(item: currentIndex, section: 0), at: .centeredHorizontally, animated: true)
        
    }
    
    @IBAction func loginButtons(_ sender: Any) {
        
        let vc = LoginVC()
        self.navigationController?.pushViewController(vc, animated: true)
        
    }
    @IBAction func registerButton(_ sender: Any) {
        
        let vc = RegisterVC()
        self.navigationController?.pushViewController(vc, animated: true)
        
    }
  
    @IBAction func languageOptionSelected(_ sender: UIButton) {
        // إعادة تعيين الصور
        arabicRadioButton.setImage(UIImage(systemName: "circle"), for: .normal)
        englishRadioButton.setImage(UIImage(systemName: "circle"), for: .normal)

        // تحديد الخيار
        sender.setImage(UIImage(systemName: "checkmark.circle.fill"), for: .normal)
        if sender.tag == 1 {
            selectedLanguage = "Arabic"
            print("Arabic selected")
        } else if sender.tag == 2 {
            selectedLanguage = "English"
            print("English selected")
        }
    }

    @IBAction func confirmButton(_ sender: Any) {
        // التحقق من الخيار
        guard let language = selectedLanguage else {
            print("Please select a language!")
            return
        }
        print("Confirmed: \(language)")
        languageSelectionView.isHidden = true
    }
}
