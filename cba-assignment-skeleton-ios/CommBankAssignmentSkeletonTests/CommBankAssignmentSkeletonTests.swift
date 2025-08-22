//  Copyright (c) 2022 Commonwealth Bank. All rights reserved.\

import XCTest
@testable import CommBankAssignmentSkeleton

class CommBankAssignmentSkeletonTests: XCTestCase {
    
    var serviceProviderMock: ServiceProviderMock!
    var vc : CBATransactionController!
    var accountDatail: AccountDetail!
    var tableView: UITableView!
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        vc = CBATransactionController()
        serviceProviderMock = ServiceProviderMock()
        vc.viewModel = TransactionViewModel(provider: serviceProviderMock)
        vc.setupUI()
        accountDatail = getData()!
        tableView = vc.tableView
        vc.loadView()
    }
    
    override func tearDownWithError() throws {
        vc = nil
        serviceProviderMock = nil
        accountDatail = nil
    }
    
    func testViewDidLoad() {
        vc.viewDidLoad()
        XCTAssertEqual(vc.navigationItem.title, Constants.StringConstant.accountDetails)
        XCTAssertNotNil(vc.tableView.dataSource)
        XCTAssertNotNil(vc.tableView)
    }
    
    
    
    func testNumberOfSections() {
        XCTAssertEqual(vc.tableView.numberOfSections, 1)
    }
    
    func testNumberOfRowsInSection1() {
        vc.viewModel.setUpDataSource(detail: accountDatail)
        XCTAssertEqual(tableView.numberOfRows(inSection: 0), 28)
    }
    
    func testCellAtIndexPathZero() {
        vc.viewModel.setUpDataSource(detail: accountDatail)
        tableView.reloadData()
        let cell =  tableView.cellForRow(at: IndexPath(row: 0, section: 0))
        XCTAssertTrue(((cell?.isKind(of: TransactionDateHeader.self)) != nil))
    }
    
//    func testCellAtIndexPathOne() {
//        vc.viewModel.setUpDataSource(detail: accountDatail)
//        tableView.reloadData()
//        let cell =  tableView.cellForRow(at: IndexPath(row: 1, section: 0))
//        XCTAssertTrue((cell != nil))
//    }
    
    func testHeaderView() {
        vc.viewModel.setUpDataSource(detail: accountDatail)
        let headerView = vc.tableView.tableHeaderView
        XCTAssertTrue(((headerView?.isKind(of: CBATransactionTableHeader.self)) != nil))
    }

    func getData() -> AccountDetail? {
        var accDetail: AccountDetail?
        serviceProviderMock.retreiveAccountDetails { detail in
            accDetail = detail
        } failure: { error in
            print(error)
        }
        return accDetail
    }
    
}

class ServiceProviderMock: ServiceProviderManagable {
    
    var isApiSuccess = true
    
    func retreiveAccountDetails(success: @escaping ((CommBankAssignmentSkeleton.AccountDetail) -> Void), failure: @escaping ((CommBankAssignmentSkeleton.NetworkError) -> Void)) {
        if isApiSuccess {
            if let bundlePath = Bundle.main.path(forResource: "Sample",
                                                 ofType: "json"),
               let jsonData = try? String(contentsOfFile: bundlePath).data(using: .utf8) {
                DecodingHandler().decode(fromData: jsonData, expecting: AccountDetail.self) { result in
                    switch result {
                    case .success( let detail):
                        success(detail)
                    case .failure(let error):
                        failure(error)
                    }
                }
            }
        } else {
            failure(NetworkError.timeout)
        }
    }
}


