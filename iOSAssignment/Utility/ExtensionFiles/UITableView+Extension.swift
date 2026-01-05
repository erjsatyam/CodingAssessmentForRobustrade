//
//  UITableView+Extension.swift
//  iOSAssignment
//
//  Created by Jyotiraditya Satyam on 04/01/26.
//

import UIKit

extension UITableView {
    func showFooterLoader() {
        let spinner = UIActivityIndicatorView(style: .medium)
        spinner.startAnimating()
        spinner.frame = CGRect(x: 0, y: 0,
                               width: self.bounds.width,
                               height: 50)
        self.tableFooterView = spinner
    }
    
    func hideFooterLoader() {
        self.tableFooterView = nil
    }
    
    func setEmptyMessage(_ message: String) {
        let messageLabel = UILabel(frame: CGRect(x: 20, y: 0, width: self.bounds.size.width - 50,
                                                 height: self.bounds.size.height))
        messageLabel.text = message
        messageLabel.numberOfLines = 0
        messageLabel.textAlignment = .center
        messageLabel.transform =  CGAffineTransform(scaleX: 1.0, y: 1.0)
        messageLabel.textColor = .lightGray
        messageLabel.font = .systemFont(ofSize: 14)
        self.backgroundView = messageLabel
    }
}
