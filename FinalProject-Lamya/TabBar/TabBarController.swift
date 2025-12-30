//
//  TabBarController.swift
//  FinalProject-Lamya
//
//  Created by lamia elhady on 14/12/2024.
//

import UIKit

class TabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
 
        if let selectedColor = UIColor(named: "IconColor") {
                self.tabBar.tintColor = selectedColor
                }
        if let unselectedColor = UIColor(named: "UnselectedColor") {
                    self.tabBar.unselectedItemTintColor = unselectedColor
                }
        
        let homeVC = HomeVC(nibName: "HomeVC", bundle: nil)
        let ticketVC = TicketVC(nibName: "TicketVC", bundle: nil)
        let movieVC = MovieVC(nibName: "MovieVC", bundle: nil)
        let profileVC = ProfileVC(nibName: "ProfileVC", bundle: nil)
        
        homeVC.tabBarItem = UITabBarItem(title: "Home", image: UIImage(named: "home"), tag: 0)
        ticketVC.tabBarItem = UITabBarItem(title: "Ticket", image: UIImage(named: "ticket-2"), tag: 1)
        movieVC.tabBarItem = UITabBarItem(title: "Movie", image: UIImage(named: "video"), tag: 2)
        profileVC.tabBarItem = UITabBarItem(title: "Profile", image: UIImage(named: "user"), tag: 3)
        
           viewControllers = [homeVC, ticketVC, movieVC, profileVC]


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
