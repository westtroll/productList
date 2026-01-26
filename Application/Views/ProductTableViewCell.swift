//
//  ProductTableViewCell.swift
//  ProductsList
//
//  Created by Даниил Алексеев on 02.12.2025.
//

import UIKit

final class ProductTableViewCell: UITableViewCell {
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: .subtitle, reuseIdentifier: reuseIdentifier)
        // Настраиваем внешний вид один раз
        textLabel?.font = .systemFont(ofSize: 17, weight: .medium)
        detailTextLabel?.font = .systemFont(ofSize: 15)
        detailTextLabel?.textColor = .secondaryLabel
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with product: Product) {
        textLabel?.text = product.nameOfProduct
        detailTextLabel?.text = "\(product.priceOfProduct) ₽"
        
        // Главное — только галочка!
        accessoryType = product.isPurchased ? .checkmark : .none
    }
}
