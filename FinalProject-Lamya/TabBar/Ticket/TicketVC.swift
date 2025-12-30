//
//  TicketVC.swift
//  FinalProject-Lamya
//
//  Created by lamia elhady on 14/12/2024.
//

import UIKit

class TicketVC: UIViewController,UITableViewDelegate,UITableViewDataSource {

    @IBOutlet weak var myTicketsLbl: UILabel!
    @IBOutlet weak var ticketsTableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        ticketsTableView.dataSource=self
        ticketsTableView.delegate=self
        
        let nib = UINib(nibName: "TicketsCell", bundle: nil)
        ticketsTableView.register(nib, forCellReuseIdentifier: "TicketsCell")
       
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TicketsCell", for: indexPath)as!TicketsCell
    
        return cell
    }
      
        
    

}
