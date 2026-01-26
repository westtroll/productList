//
//  ShoppingListViewController.swift
//  ProductsList
//
//  Created by Даниил Алексеев on 02.12.2025.
//

import UIKit

final class ShoppingListViewController: UIViewController {
    
    private let tableView = UITableView()
    
    private var products: [Product] {
        ShoppingList.shared.product
    }
    
    // Футер с итоговой суммой
    private lazy var footerView = ShoppingCartFooterView(
        frame: CGRect(x: 0, y: 0, width: 0, height: 80) // ширина будет подогнана таблицей автоматически
    )
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
        tableView.tableFooterView = footerView   // подключаем футер
        updateTotalSum()                         // сразу показываем сумму
    }
    
    private func setupUI() {
        title = "Список покупок"
        navigationController?.navigationBar.prefersLargeTitles = true
        view.backgroundColor = .systemBackground
    }
    
    private func setupTableView() {
        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        tableView.register(ProductTableViewCell.self, forCellReuseIdentifier: "productCell")
        tableView.dataSource = self
        tableView.delegate = self
        
        // Убираем пустые строки внизу (кроме нашего футера)
        tableView.tableFooterView = footerView
    }
    
    // MARK: - Обновление суммы
    private func updateTotalSum() {
        let total = products
            .filter { $0.isPurchased }
            .reduce(0.0) { $0 + $1.priceOfProduct }   // 0.0, чтобы результат был Double
        
        footerView.updateTotalPrice(total)
    }
}

// MARK: - UITableViewDataSource
extension ShoppingListViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        products.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "productCell", for: indexPath) as! ProductTableViewCell
        
        let product = products[indexPath.row]
        cell.configure(with: product)   // сюда потом добавим галочку и зачёркивание
        return cell
    }
}

// MARK: - UITableViewDelegate
extension ShoppingListViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        // 1. Меняем данные
        ShoppingList.shared.product[indexPath.row].isPurchased.toggle()
        
        // 2. Обновляем ячейку — она сама поставит/уберёт галочку
        tableView.reloadRows(at: [indexPath], with: .automatic)
        
        // 3. Пересчитываем сумму
        updateTotalSum()
        
        // 4. Убираем выделение
        tableView.deselectRow(at: indexPath, animated: true)
    }
}

