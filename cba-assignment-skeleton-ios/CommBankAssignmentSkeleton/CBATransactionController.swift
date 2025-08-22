//  Copyright (c) 2022 Commonwealth Bank. All rights reserved.

import UIKit

final class CBATransactionController: UITableViewController {
    
    lazy var viewModel: TransactionViewModel = {
        let viewModel = TransactionViewModel()
       return viewModel
    }()
    
    lazy var progressView: ProgressView = {
        ProgressView()
    }()
    
    lazy var tableHeader: CBATransactionTableHeader = {
        CBATransactionTableHeader(reuseIdentifier: "CBATransactionTableHeader")
    }()
    
//    lazy var tableView: UITableView = {
//        let tableView = UITableView()
//        tableView.separatorStyle = .none
//        tableView.dataSource = self
//        tableView.estimatedRowHeight = 200.0
//        tableView.rowHeight = UITableView.automaticDimension
//        return tableView
//    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        viewModel.fetchAccountDetail()
    }
    
    func setupUI() {
        configureTableView()
        navigationItem.title = viewModel.navigationTitle
        viewModel.viewDelegate = self
    }
    
    private func configureTableView() {
        setUpTableView()
        registerCells()
    }
    
    private func setUpTableView() {
//        tableView.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(tableView)
//
//        NSLayoutConstraint.activate([
//            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0),
//            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0),
//            tableView.topAnchor.constraint(equalTo: view.topAnchor, constant: 0),
//            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -10)
//        ])
        
        tableView.separatorStyle = .none
        tableView.dataSource = self
        tableView.estimatedRowHeight = 200.0
        tableView.rowHeight = UITableView.automaticDimension
    }
    
    private func registerCells() {
        tableView.registerReusableCell(cellType: TransactionCell.self)
        tableView.registerReusableCell(cellType: TransactionDateHeader.self)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        tableHeader.frame.size.height = tableHeader.systemLayoutSizeFitting(CGSize(width: view.bounds.width, height: 0)).height
    }
    
}


extension CBATransactionController {
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfRows(section)
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        var cell = UITableViewCell()
        guard let cellViewModel = viewModel.cellForRow(index: indexPath) else {
            return cell
        }
        switch cellViewModel.rowType {
        case .transaction:
            let transactionCell: TransactionCell = tableView.dequeueReusableCell(withClass: TransactionCell.self, for: indexPath)
            if let viewModel = cellViewModel as? TransactionCellViewModel {
                transactionCell.cellViewModel = viewModel
                cell = transactionCell
            }
        case .transactionDateHeader:
            let TransactionDateHeader: TransactionDateHeader = tableView.dequeueReusableCell(withClass: TransactionDateHeader.self, for: indexPath)
            if let viewModel = cellViewModel as? TransactionDateHeaderCellViewModel {
                TransactionDateHeader.cellViewModel = viewModel
                cell = TransactionDateHeader
            }
        }
        return cell
    }
}


