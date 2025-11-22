//
//  LoginManager.swift
//  TestingTest
//
//  Created by Fırat İlhan on 23.11.2025.
//

import Foundation



class LoginManager {
    
    func login(username: String, password: String) -> Bool {
        if username == "firatilhan" && password == "123123" {
            return true
        } else {
            return false
        }
    }
}
