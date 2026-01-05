//
//  ProductDetailsVC.swift
//  iOSAssignment
//
//  Created by Jyotiraditya Satyam on 04/01/26.
//

import UIKit

class ProductDetailsVC: UIViewController {
    
    // MARK: - IBOutlet propertys
    @IBOutlet weak var productImageView: UIImageView!
    @IBOutlet weak var specsTableView: UITableView!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var categoryLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var brandLabel: UILabel!
    @IBOutlet weak var stockLabel: UILabel!
    
    // MARK: - NSLayoutConstraint
    @IBOutlet weak var spacsTableViewHeightConstraint: NSLayoutConstraint!
    
    // MARK: - Type propertys
    var productDetails: ElectronicList?
    private var specs: [String: Any] = [:]
    
    // MARK: - UIViewController life cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        initialSetup()
    }
    
    // MARK: - Private helper methods
    private func initialSetup() {
        self.title = productDetails?.title ?? "Details"
        self.descriptionLabel.text = productDetails?.description
        self.categoryLabel.text = "Category: \(productDetails?.category ?? "")"
        self.priceLabel.text = "Price: ₹\(productDetails?.price ?? 0.0)"
        self.brandLabel.text = "Brand: \(productDetails?.brand ?? "")"
        self.stockLabel.text = "Stock: \(productDetails?.stock ?? 0)"
        
        DispatchQueue.main.async {
            if let specs = self.productDetails?.specs {
                let dict = self.propertiesToDictionary(specs)
                
                self.specs = dict
                self.specsTableView.reloadData()
                let height = self.specsTableView.contentSize.height
                self.spacsTableViewHeightConstraint.constant = height
            }
        }
        
        self.productImageView.showImageWith(uri: productDetails?.image,
                                            defaultImage: UIImage(resource: .icDefault))
    }
    
    private func propertiesToDictionary(_ object: Any) -> [String: Any] {
        Dictionary(
            uniqueKeysWithValues: Mirror(reflecting: object).children.compactMap { child in
                guard
                    let key = child.label,
                    let value = unwrapOptional(child.value)
                else { return nil }
                
                return (key, value)
            }
        )
    }
    
    private func unwrapOptional(_ value: Any) -> Any? {
        let mirror = Mirror(reflecting: value)
        return mirror.displayStyle == .optional
        ? mirror.children.first?.value
        : value
    }
    
    private func displayValue(_ value: Any?) -> String {
        switch value {
        case let val as String:
            return val
        case let val as Int:
            return "\(val)"
        case let val as Double:
            return "\(val)"
        case let val as Bool:
            return val ? "Yes" : "No"
        default:
            return "-"
        }
    }
}

// MARK: - UITableView DataSource
extension ProductDetailsVC: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        specs.keys.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "specsTVCell", for: indexPath)
        let keys = Array(specs.keys)
        let key = keys[indexPath.row]
        let value = specs[key]
        
        cell.textLabel?.text = "\(key): \(displayValue(value))"
        return cell
    }
}

// MARK: - UITableView Delegate
extension ProductDetailsVC: UITableViewDelegate {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        20
    }
}
