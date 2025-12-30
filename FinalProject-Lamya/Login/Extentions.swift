//
//  Extentions.swift
//  FinalProject-Lamya
//
//  Created by lamia elhady on 22/12/2024.
//

import Foundation
import UIKit
extension UIViewController {
    func push(_ vc : UIViewController){
        self.navigationController?.pushViewController(vc, animated: true)
    }
}
