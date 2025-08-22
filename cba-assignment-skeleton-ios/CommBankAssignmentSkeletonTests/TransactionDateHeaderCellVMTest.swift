//
//  TransactionDateHeaderCellVMTest.swift
//  CommBankAssignmentSkeletonTests
//
//  Created by Keerthi Chinivar on 13/01/23.
//

import XCTest
@testable import CommBankAssignmentSkeleton

final class TransactionDateHeaderCellVMTest: XCTestCase {
    
    var transactionDateHeaderCellViewModel: TransactionDateHeaderCellViewModel!

    override func setUpWithError() throws {
        try super.setUpWithError()
        let date = DateFormatter.for(format: "dd/MM/yyyy").date(from: "1/1/2023")
//        let transcation = TransactionCellViewModel(transaction: Transaction(id: "123", description: "Desc", effectiveDate: date, amount: 100, atmId: "123", isPending: false))
        transactionDateHeaderCellViewModel = TransactionDateHeaderCellViewModel(effectiveDate: date!)
    }

    override func tearDownWithError() throws {
        transactionDateHeaderCellViewModel = nil
    }
    
    func testTransactionAmt() {
        XCTAssertEqual(transactionDateHeaderCellViewModel.effectiveDateString, "01 Jan 2023")
    }
    
    func testTransactionDescription() {
        XCTAssertEqual(transactionDateHeaderCellViewModel.numberOfDaysLapsed, "12 Days Ago")
    }

}

