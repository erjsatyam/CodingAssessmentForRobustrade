//
//  ElectronicListTableViewCell.swift
//  iOSAssignment
//
//  Created by Jyotiraditya Satyam on 03/01/26.
//

import UIKit

class ElectronicListTableViewCell: UITableViewCell {
    
    // MARK: - IBOutlet propertys
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var categoryLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var productImageView: UIImageView!
    
    static let identifier: String = "ElectronicListTableViewCell"
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func setupCellData(with electronic: ElectronicList?) {
        self.titleLabel.text = electronic?.title
        self.categoryLabel.text = electronic?.category
        self.priceLabel.text = "₹\(electronic?.price ?? 0.0)"
        self.descriptionLabel.text = electronic?.description
        self.productImageView.showImageWith(uri: electronic?.image,
                                            defaultImage: UIImage(resource: .icDefault))
    }
}
