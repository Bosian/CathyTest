//
//  MemberCell.swift
//  CathyTest
//
//  Created by 劉柏賢 on 2026/4/15.
//

import UIKit

class MemberCell: UITableViewCell {
    
    @IBOutlet weak var nameLabel: UILabel!
    
    var viewModel: MemberCellViewModel! {
        didSet {
            nameLabel.text = viewModel.model.name
        }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
    }
}
