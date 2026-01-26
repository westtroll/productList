//
//  ShoppingCartFooterView.swift
//  ProductsList
//
//  Created by Даниил Алексеев on 02.12.2025.
//

import UIKit

// Наследуемся от UIView, тк нам нужен кусочек экрана, в нашем случае это label и separator
// Наследуемся от UIViewController когда нам нужен полоценный экран с жизненным циклом и тд
class ShoppingCartFooterView: UIView {

    private let totalPriceLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 17, weight: .medium)
        label.textAlignment = .center
        label.textColor = .gray
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError( "init(coder:) has not been implemented" )
    }
    
    private func setupView() {
        backgroundColor = .white
        addSubview(totalPriceLabel)
        
        NSLayoutConstraint.activate([
            totalPriceLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            totalPriceLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            totalPriceLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -12),
            totalPriceLabel.topAnchor.constraint(equalTo: topAnchor, constant: 12)
        ])
        
        let separator = UIView()
        separator.backgroundColor = .lightGray
        separator.translatesAutoresizingMaskIntoConstraints = false
        addSubview(separator)
        
        NSLayoutConstraint.activate([
            separator.heightAnchor.constraint(equalToConstant: 0.5),
            separator.leadingAnchor.constraint(equalTo: leadingAnchor),
            separator.trailingAnchor.constraint(equalTo: trailingAnchor),
            separator.topAnchor.constraint(equalTo: topAnchor)
        ])
    }
    
    func updateTotalPrice(_ total: Double) {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal // Обычное число с разделителями
        formatter.minimumFractionDigits = 2 // Минимум 2 знака после запятой
        formatter.maximumFractionDigits = 2 // Не больше двух знаков после запятой
        
        let formatted = formatter.string(from: NSNumber(value: total)) ?? "\(total)"
                totalPriceLabel.text = "К оплате: \(formatted) ₽"
                
                // Если ничего не куплено — можно подсветить красным
                totalPriceLabel.textColor = total > 0 ? .label : .secondaryLabel
            }
    }



