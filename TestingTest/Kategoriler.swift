//
//  Kategoriler.swift
//  TestingTest
//
//  Created by Fırat İlhan on 27.11.2025.
//

import Foundation


struct Category: Codable {
    let kategori_id: String
    let kategori_resim: String
    let kategori_ad: String
}

struct CategoryResponse: Codable {
    let status: String
    let data: [Category]
}

class CategoryService {
    
    func fetchCategories(completion: @escaping (CategoryResponse?) -> Void) {
        guard let url = URL(string: "https://www.swiftogreniyorum.com/adam_getir_app/kategoriler.php") else {
            completion(nil)
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            if error != nil {
                completion(nil)
                return
            }
            
            guard let data = data else {
                completion(nil)
                return
            }
            
            let response = try? JSONDecoder().decode(CategoryResponse.self, from: data)
            completion(response)
            
        }.resume()
    }
}

class CategoryViewModel {
    private let service = CategoryService()
    
    var categories: [Category] = []
    
    func loadCategories(completion: @escaping () -> Void) {
        service.fetchCategories { response in
            self.categories = response?.data ?? []
            completion()
        }
    }
}


