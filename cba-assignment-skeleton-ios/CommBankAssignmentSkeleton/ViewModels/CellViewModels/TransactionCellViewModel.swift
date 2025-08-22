//
//  TransactionCellViewModel.swift
//  CommBankAssignmentSkeleton
//
//  Created by Keerthi Chinivar on 12/01/23.
//

import Foundation
import UIKit

struct TransactionCellViewModel: TransactionViewRowDisplayable {
    
    private(set) var transaction: Transaction
    
    var rowType: RowType = .transaction
    
    init(transaction: Transaction) {
        self.transaction = transaction
    }
    
    var showATM : Bool {
        transaction.atmId != nil
    }
    
    var transactionAmt: String {
        transaction.amount.formattedAsLocalCurrency
    }
    
    var transactionDescription: NSAttributedString? {
        let description  = transaction.isPending ? Constants.StringConstant.pendingText +  transaction.description : transaction.description
        return description.convertHtmlToAttributedStringWithCSS(font: Font.helveticaNeue_light16, csscolor: "Black")
    }

}




