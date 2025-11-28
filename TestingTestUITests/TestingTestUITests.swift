//
//  TestingTestUITests.swift
//  TestingTestUITests
//
//  Created by Fırat İlhan on 22.11.2025.
//

import XCTest

final class TestingTestUITests: XCTestCase {
    
    func testLoginButtonTrue() throws {
        let app = XCUIApplication()
        app.launch()

        app.activate()
        let usernameText = app/*@START_MENU_TOKEN@*/.textFields["Username:"]/*[[".otherElements.textFields[\"Username:\"]",".textFields[\"Username:\"]"],[[[-1,1],[-1,0]]],[0]]@END_MENU_TOKEN@*/.firstMatch
        usernameText.tap()
        usernameText.typeText("firatilhan")
        
        let password = app/*@START_MENU_TOKEN@*/.textFields["Password"]/*[[".otherElements.textFields[\"Password\"]",".textFields[\"Password\"]"],[[[-1,1],[-1,0]]],[0]]@END_MENU_TOKEN@*/.firstMatch
        password.tap()
        password.typeText("123123")
        let loginButton = app/*@START_MENU_TOKEN@*/.staticTexts["Log In"]/*[[".buttons",".staticTexts",".staticTexts[\"Log In\"]"],[[[-1,2],[-1,0,1]],[[-1,2],[-1,1]]],[0]]@END_MENU_TOKEN@*/.firstMatch
        loginButton.tap()
        
        let yeniSayfaAcildiMi = app.windows.element(boundBy: 1)
        yeniSayfaAcildiMi.tap()
        
        XCTAssertTrue(yeniSayfaAcildiMi.exists)
        
    }



    
    func testLoginButtonFalse() throws {
        // UI tests must launch the application that they test.
        let app = XCUIApplication()
        app.launch()

        app.activate()
        let usernameText = app/*@START_MENU_TOKEN@*/.textFields["Username:"]/*[[".otherElements.textFields[\"Username:\"]",".textFields[\"Username:\"]"],[[[-1,1],[-1,0]]],[0]]@END_MENU_TOKEN@*/.firstMatch
        usernameText.tap()
        usernameText.typeText("firatilhan")
        
        let password = app/*@START_MENU_TOKEN@*/.textFields["Password"]/*[[".otherElements.textFields[\"Password\"]",".textFields[\"Password\"]"],[[[-1,1],[-1,0]]],[0]]@END_MENU_TOKEN@*/.firstMatch
        password.tap()
        password.typeText("123456")
        let loginButton = app/*@START_MENU_TOKEN@*/.staticTexts["Log In"]/*[[".buttons",".staticTexts",".staticTexts[\"Log In\"]"],[[[-1,2],[-1,0,1]],[[-1,2],[-1,1]]],[0]]@END_MENU_TOKEN@*/.firstMatch
        loginButton.tap()
        

        let yeniSayfaAcildiMi = app.windows.element(boundBy: 0)
        yeniSayfaAcildiMi.tap()
        
        XCTAssertTrue(yeniSayfaAcildiMi.exists)
         
    }

    
    func testLogOutButtonTrue() throws {
        let app = XCUIApplication()
        app.activate()
        
        let logOutButton = app/*@START_MENU_TOKEN@*/.staticTexts["Logout"]/*[[".buttons",".staticTexts",".staticTexts[\"Logout\"]"],[[[-1,2],[-1,0,1]],[[-1,2],[-1,1]]],[0]]@END_MENU_TOKEN@*/.firstMatch
        logOutButton.tap()
        let loginPageAcildiMi = app.windows/*@START_MENU_TOKEN@*/.firstMatch/*[[".containing(.other, identifier: nil).firstMatch",".firstMatch"],[[[-1,1],[-1,0]]],[0]]@END_MENU_TOKEN@*/
        XCTAssertTrue(loginPageAcildiMi.exists)

        
    }

}
