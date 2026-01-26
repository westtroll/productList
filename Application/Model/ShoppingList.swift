//
//  ShoppingList.swift
//  ProductsList
//
//  Created by Даниил Алексеев on 02.12.2025.
//

import Foundation

final class ShoppingList {
    
    static let shared = ShoppingList()
    
    var product: [Product] = [
        Product(nameOfProduct: "Сыр", priceOfProduct: 230.99),
        Product(nameOfProduct: "Липтон", priceOfProduct: 120.89),
        Product(nameOfProduct: "Колбаса", priceOfProduct: 340.33),
        Product(nameOfProduct: "Бананы", priceOfProduct: 143.44)
    ]
    
    private init() {}
    
}
