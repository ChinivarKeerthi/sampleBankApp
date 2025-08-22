//
//  AccountDetailCellViewModel.swift
//  CommBankAssignmentSkeleton
//
//  Created by Keerthi Chinivar on 12/01/23.
//

import Foundation


struct AccountDetailHeaderCellViewModel: TransactionViewSectionDisplayable {
    
    private(set) var account: Account
 
    init(account: Account) {
        self.account = account
    }
    
    var accountName: String {
        account.accountName
    }
    
    var accountNum: String {
        account.accountNumber
    }
    
    var availableFund: String {
        account.available.formattedAsLocalCurrency
    }
    
    var availableBalance: String {
        account.balance.formattedAsLocalCurrency
    }
    
    var image: String {
         "accountsimagetransactional"
    }
    
}




