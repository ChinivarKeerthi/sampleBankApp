//
//  TransactionCellViewModelTest.swift
//  CommBankAssignmentSkeletonTests
//
//  Created by Keerthi Chinivar on 13/01/23.
//

import XCTest
@testable import CommBankAssignmentSkeleton

final class TransactionCellViewModelTest: XCTestCase {
    
    var transactionCellViewModel: TransactionCellViewModel!

    override func setUpWithError() throws {
        try super.setUpWithError()
        transactionCellViewModel = TransactionCellViewModel(transaction: Transaction(id: "123", description: "Desc", effectiveDate: Date(), amount: 100, atmId: "123", isPending: false))
    }

    override func tearDownWithError() throws {
        transactionCellViewModel = nil
    }
    
    func testTransactionAmt() {
        XCTAssertEqual(transactionCellViewModel.transactionAmt, "$100.00")
    }
    
    func testTransactionDescription() {
        XCTAssertEqual(transactionCellViewModel.transactionDescription?.string, "Desc")
    }
    
    func testTransactionDescriptionIsPending() {
        transactionCellViewModel = TransactionCellViewModel(transaction: Transaction(id: "123", description: "Desc", effectiveDate: Date(), amount: 100, atmId: "123", isPending: true))
        XCTAssertEqual(transactionCellViewModel.transactionDescription?.string, "PENDING: Desc")
    }

}
