//
//  TestingTestTests.swift
//  TestingTestTests
//
//  Created by Fırat İlhan on 22.11.2025.
//

import XCTest
@testable import TestingTest // Uygulama adınız "TestingTest" olduğu varsayıldı.

final class TestingTestTests: XCTestCase {
    //birim testi. fonksiyon görevini yerine getiriyor mu getirmiyor mu
    //XCTAssertEqual(result, 2)  bu fonksiyonun amacı result ile sayının eşit olup olmadığını kontrol eder. eşit çıkmazsa hata verir.
    
    let math = MathFunctions()
    func testAddFunction() {
        let result = math.add(sayi1: 3, sayi2: 4)
        
        XCTAssertEqual(result, 7)
    }
    
    func testSubtractFunction() {
        let result = math.subtract(sayi1: 5, sayi2: 2)
        
        XCTAssertEqual(result, 3)
    }
    
    func testMultiplyFunction() {
        let result = math.multiply(sayi1: 3, sayi2: 4)
        
        XCTAssertEqual(result, 12)
    }
    func testDivideFunction() {
        let result = math.divide(sayi1: 12, sayi2: 4)
           
        XCTAssertEqual(result, 3)
    }
    
    
    


    
    
    
    
}
