//
//  TransactionCell.swift
//  CommBankAssignmentSkeleton
//
//  Created by Keerthi Chinivar on 12/01/23.
//

import Foundation
import UIKit

class TransactionCell: UITableViewCell {

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureViews()
    }
    
    
    let transactionDetailInfoView: UIView = {
        let view = UIView()
        return view
    }()
    
    
    let transactionDescriptionLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = Font.helveticaNeue_light16
        lbl.numberOfLines = 0
        lbl.textAlignment = .left
        return lbl
    }()
    
    let transactionAmtLabel: UILabel = {
        let lbl = UILabel()
        lbl.numberOfLines = 0
        lbl.font = Font.helveticaNeue_Bold16
        lbl.textAlignment = .right
        return lbl
    }()
    
    
    let transactionATMImg : UIImageView = {
        let imgView = UIImageView()
        imgView.image = UIImage(named: "FindUsIcon")
        imgView.contentMode = .center
        return imgView
    }()
    
    
    private func configureViews() {
        
        transactionDetailInfoView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(transactionDetailInfoView)
        
        NSLayoutConstraint.activate([
            transactionDetailInfoView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 15),
            transactionDetailInfoView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 5),
            transactionDetailInfoView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -15),
            transactionDetailInfoView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -5)
        ])
        
        
        transactionAmtLabel.setContentHuggingPriority(UILayoutPriority.init(rawValue: 1000), for: .horizontal)
        let transactionDetailInfoViewStack = UIStackView(arrangedSubviews: [transactionDescriptionLabel, transactionAmtLabel])
        transactionDetailInfoViewStack.distribution = .fillProportionally
        transactionDetailInfoViewStack.axis = .horizontal
        transactionDetailInfoViewStack.spacing = 5
        transactionATMImg.setContentHuggingPriority(UILayoutPriority.init(rawValue: 1000), for: .horizontal)


        let transactionDetailInfoImageStack = UIStackView(arrangedSubviews: [transactionATMImg, transactionDetailInfoViewStack])
        transactionDetailInfoImageStack.distribution = .fill
        transactionDetailInfoImageStack.axis = .horizontal
        transactionDetailInfoImageStack.spacing = 15
        transactionDetailInfoImageStack.translatesAutoresizingMaskIntoConstraints = false
        transactionDetailInfoView.addSubview(transactionDetailInfoImageStack)

        NSLayoutConstraint.activate([
            transactionDetailInfoImageStack.leadingAnchor.constraint(equalTo: transactionDetailInfoView.leadingAnchor, constant: 0),
            transactionDetailInfoImageStack.trailingAnchor.constraint(equalTo: transactionDetailInfoView.trailingAnchor, constant: 0),
            transactionDetailInfoImageStack.topAnchor.constraint(equalTo: transactionDetailInfoView.topAnchor, constant: 0),
            transactionDetailInfoImageStack.bottomAnchor.constraint(equalTo: transactionDetailInfoView.bottomAnchor, constant: 0)
        ])
        
    }
    
    
    
    var cellViewModel: TransactionCellViewModel? {
        didSet {
            configureUI()
        }
    }
    
    func configureUI() {
        selectionStyle = .none
        separatorInset = .zero
        transactionATMImg.isHidden = !(cellViewModel?.showATM ?? false)
        transactionDescriptionLabel.attributedText = cellViewModel?.transactionDescription
        transactionAmtLabel.text = cellViewModel?.transactionAmt
    }

}
