//
//  HomePage.swift
//  TestingTest
//
//  Created by Fırat İlhan on 22.11.2025.
//

import UIKit

class HomePage: UIViewController {

    var username2:String?
    
    @IBOutlet weak var usernameText: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        if let username = username2 {
            usernameText.text = "Welcome Home Page - \(username)"
        }
    }
    



}
