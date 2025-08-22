//
//  TransactionDateHeader.swift
//  CommBankAssignmentSkeleton
//
//  Created by Keerthi Chinivar on 12/01/23.
//

import Foundation
import UIKit

class TransactionDateHeader: UITableViewCell {
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureViews()
    }
    
    
    let transactionDateInfoView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(named: "HeaderColor")
        return view
    }()
    
    let effectiveDateLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = Font.helveticaNeue_Bold16
        lbl.textAlignment = .left
        return lbl
    }()
    
    
    let effectiveDaysLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = Font.helveticaNeue_Bold16
        lbl.textAlignment = .right
        return lbl
    }()
    
    private func configureViews() {
        
        transactionDateInfoView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(transactionDateInfoView)
        
        NSLayoutConstraint.activate([
            transactionDateInfoView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 0),
            transactionDateInfoView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 0),
            transactionDateInfoView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: 0),
            transactionDateInfoView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: 0)
        ])
        
        
        let transactionDateStack = UIStackView(arrangedSubviews: [effectiveDateLabel, effectiveDaysLabel])
        transactionDateStack.distribution = .fillEqually
        transactionDateStack.axis = .horizontal
        transactionDateStack.spacing = 5
        transactionDateStack.translatesAutoresizingMaskIntoConstraints = false
        transactionDateInfoView.addSubview(transactionDateStack)
        
        NSLayoutConstraint.activate([
            transactionDateStack.leadingAnchor.constraint(equalTo: transactionDateInfoView.leadingAnchor, constant: 15),
            transactionDateStack.topAnchor.constraint(equalTo: transactionDateInfoView.topAnchor, constant: 10),
            transactionDateStack.trailingAnchor.constraint(equalTo: transactionDateInfoView.trailingAnchor, constant: -15),
            transactionDateStack.bottomAnchor.constraint(equalTo: transactionDateInfoView.bottomAnchor, constant: -10),
        ])
        
        
        
    }
    
    
    
    var cellViewModel: TransactionDateHeaderCellViewModel? {
        didSet {
            configureUI()
        }
    }
    
    func configureUI() {
        selectionStyle = .none
        separatorInset = .zero
      
        effectiveDateLabel.text = cellViewModel?.effectiveDateString
        effectiveDaysLabel.text = cellViewModel?.numberOfDaysLapsed
        
    }
    
}
