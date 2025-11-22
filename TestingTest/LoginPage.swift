//
//  ViewController.swift
//  TestingTest
//
//  Created by Fırat İlhan on 22.11.2025.
//

import UIKit

class LoginPage: UIViewController {

    @IBOutlet weak var usernameText: UITextField!
    @IBOutlet weak var passwordText: UITextField!
    
    let math = MathFunctions()
    let loginManager = LoginManager()
    var username: String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
    }
    
    @IBAction func loginButton(_ sender: Any) {
        guard let username = usernameText.text, let password = passwordText.text else { return }
        
        let result = loginManager.login(username: username, password: password)
        
        if result {
            
            self.username = usernameText.text

            performSegue(withIdentifier: "toAnasayfa", sender: nil)
        } else {
            print("Hatalı giriş")
        }
        
    }

        
    

    

    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toAnasayfa" {
            let hedefVC = segue.destination as! HomePage
            hedefVC.username2 = username
        }
    }

}

