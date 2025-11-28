//
//  TestingTestTests.swift
//  TestingTestTests
//
//  Created by Fırat İlhan on 22.11.2025.
//

import XCTest
@testable import TestingTest

final class TestingTestTests: XCTestCase {
    
    let math = MathFunctions()
    
    func testAddFunction() {
        let result = math.topla(sayi1: 3, sayi2: 4)
        
        XCTAssertEqual(result, 7)
    }
    
    func testSubtractFunction() {
        let result = math.cikar(sayi1: 5, sayi2: 2)
        
        XCTAssertEqual(result, 3)
    }
    
    func testMultiplyFunction() {
        let result = math.carp(sayi1: 3, sayi2: 4)
        
        XCTAssertEqual(result, 12)
    }
    func testDivideFunction() {
        let result = math.bol(sayi1: 12, sayi2: 4)
           
        XCTAssertEqual(result, 3)
        XCTAssertGreaterThan(result, 0)
    }
    
    






    func testCategoryIntegration() {
        let viewModel = CategoryViewModel()
        let expectation = XCTestExpectation(description: "Categories loaded")
        
        viewModel.loadCategories {
            expectation.fulfill()
        }
        
        wait(for: [expectation], timeout: 5.0)
        
        // ASSERT bölümü
        XCTAssertFalse(viewModel.categories.isEmpty, "Kategori listesi boş geldi!")

        let first = viewModel.categories.first!
        
        // Beklenen JSON key'lerinin parse edildiğini doğrula:
        XCTAssertNotNil(first.kategori_id)
        XCTAssertNotNil(first.kategori_ad)
        XCTAssertNotNil(first.kategori_resim)
    }



}
