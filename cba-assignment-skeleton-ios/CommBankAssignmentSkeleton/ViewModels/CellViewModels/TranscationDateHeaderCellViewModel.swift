//
//  TransactionDateHeaderCellViewModel.swift
//  CommBankAssignmentSkeleton
//
//  Created by Keerthi Chinivar on 12/01/23.
//

import Foundation

struct TransactionDateHeaderCellViewModel: TransactionViewRowDisplayable {
    
    private(set) var effectiveDate: Date
   
    var rowType: RowType = .transactionDateHeader
    
    init(effectiveDate: Date) {
        self.effectiveDate = effectiveDate
    }
    
    var numberOfDaysLapsed: String {
        let diffInDays = Calendar.current.dateComponents([.day], from: effectiveDate, to: Date()).day ?? 0
        return "\(diffInDays) " + Constants.StringConstant.daysAgo
    }
    
    var effectiveDateString: String {
        let formatter = DateFormatter.for(format: "dd MMM yyyy")
        let stringDate = formatter.string(from: effectiveDate)
        return stringDate
    }
    
}
