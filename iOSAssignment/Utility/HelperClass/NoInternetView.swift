//
//  NoInternetView.swift
//  iOSAssignment
//
//  Created by Jyotiraditya Satyam on 04/01/26.
//

import UIKit

final class NoInternetView: UIView {
    
    private let imageView = UIImageView()
    private let titleLabel = UILabel()
    private let retryButton = UIButton(type: .system)
    
    var onRetry: (() -> Void)?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        backgroundColor = .systemBackground
        
        imageView.image = UIImage(resource: .icNoInternet)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        titleLabel.text = "No Internet Connection"
        titleLabel.textColor = .secondaryLabel
        titleLabel.font = .systemFont(ofSize: 16, weight: .medium)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        retryButton.setTitle("Retry", for: .normal)
        retryButton.addTarget(self, action: #selector(retryTapped), for: .touchUpInside)
        retryButton.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(imageView)
        addSubview(titleLabel)
        addSubview(retryButton)
        
        NSLayoutConstraint.activate([
            imageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            imageView.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -40),
            
            titleLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 12),
            titleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            retryButton.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            retryButton.centerXAnchor.constraint(equalTo: centerXAnchor)
        ])
    }
    
    @objc private func retryTapped() {
        onRetry?()
    }
}
