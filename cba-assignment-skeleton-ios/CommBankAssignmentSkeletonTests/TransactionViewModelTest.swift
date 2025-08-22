//
//  TransactionViewModelTest.swift
//  CommBankAssignmentSkeletonTests
//
//  Created by Keerthi Chinivar on 13/01/23.
//

import XCTest
@testable import CommBankAssignmentSkeleton

final class TransactionViewModelTest: XCTestCase {

    var transactionViewModel: TransactionViewModel!
    var accountDatail: AccountDetail!
    
    override func setUpWithError() throws {
        accountDatail = getData()!
        transactionViewModel = TransactionViewModel(provider: ServiceProviderMock())
        transactionViewModel.setUpDataSource(detail: accountDatail)
    }

    override func tearDownWithError() throws {
        transactionViewModel = nil
    }

    func testNumberOfRows() {
        XCTAssertEqual(transactionViewModel.numberOfRows(0), 28)
    }
    
    func testCellForRow() {
        let cellViewModelModel = transactionViewModel.cellForRow(index: IndexPath(row: 0, section: 0))
        if let model =  cellViewModelModel as? TransactionDateHeaderCellViewModel {
            XCTAssertEqual(model.rowType, .transactionDateHeader)
        }
    }

    func getData() -> AccountDetail? {
        var accDetail: AccountDetail?
        ServiceProviderMock().retreiveAccountDetails { detail in
            accDetail = detail
        } failure: { error in
            print(error)
        }
        return accDetail
    }
    

}
