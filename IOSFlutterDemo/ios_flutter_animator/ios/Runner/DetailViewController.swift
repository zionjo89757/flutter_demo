//
//  DetailViewController.swift
//  Runner
//
//  Created by Onion on 2026/2/24.
//

import UIKit

class DetailViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "原生详情"
        view.backgroundColor = .systemBackground
        
        let label = UILabel()
        label.text = "原生导航栈中的页面"
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 18)
        label.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
}
