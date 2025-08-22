//
//  TransactionViewModel.swift
//  CommBankAssignmentSkeleton
//
//  Created by Keerthi Chinivar on 11/01/23.
//

import Foundation

protocol TransactionViewSectionDisplayable {
    
}

protocol TransactionViewRowDisplayable {
    var rowType: RowType {get set}
}

enum RowType {
    case transaction
    case transactionDateHeader
}

struct DataSource {
    let section: TransactionViewSectionDisplayable
    let rows: [TransactionViewRowDisplayable]
}


final class TransactionViewModel {
    private(set) var provider: ServiceProviderManagable
    weak var viewDelegate: CBATransactionViewDeleagate?
    private let reachability = try? Reachability()
    
    private var dataSource: DataSource? {
        didSet {
            viewDelegate?.handledTransactionViewState(.hideIndicator)
            if let accountDetailHeader = dataSource?.section {
                viewDelegate?.handledTransactionViewState(.updateHeaderView(accountDetailHeader))
            }
            viewDelegate?.handledTransactionViewState(.reloadTableViewData)
        }
    }
    
//    ServiceProvider(newtworkManager: NetworkManager()
    init(provider: ServiceProviderManagable = DatabaseHandler(localStoreManager: LocalStoreHandler())) {
        self.provider = provider
    }
    
    var navigationTitle: String {
        return Constants.StringConstant.accountDetails
    }
    
    var  isNotConnectedToInternet: Bool {
         reachability?.connection == .unavailable
    }
    
//    func loadData(_ queue: DispatchQueue = DispatchQueue.global(qos: .background) ) {
//        viewDelegate?.handledTransactionViewState(.showIndicator)
//        let workItem = DispatchWorkItem(block: fetchAccountDetail)
//        queue.async(execute: workItem)
//    }
    
    func fetchAccountDetail() {
        viewDelegate?.handledTransactionViewState(.showIndicator)
        provider.retreiveAccountDetails { [weak self] detail in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.setUpDataSource(detail: detail)
            }
        } failure: { error in
            DispatchQueue.main.async {
                self.viewDelegate?.handledTransactionViewState(.hideIndicator)
                self.viewDelegate?.handledTransactionViewState(.showError(error))
            }
        }
    }
    
    func setUpDataSource(detail: AccountDetail) {
        let accountDetailHeader = AccountDetailHeaderCellViewModel(account: detail.account)
        let rows = getTransactionViewDisplayableRows(detail: detail)
        dataSource = DataSource(section: accountDetailHeader, rows: rows)
    }
    
    private func getTransactionViewDisplayableRows(detail: AccountDetail) -> [TransactionViewRowDisplayable] {
        
        var cellViewModel: [TransactionViewRowDisplayable] = []
        
        let pendingTransaction = detail.pending.map {
            var transaction = $0
            transaction.isPending = true
            return transaction
        }
        
        let allTransactions: [Transaction] = detail.transactions + pendingTransaction
        
        let groupByDateTransactions = groupby(dateComponents: [.day, .year, .month], allTransactions: allTransactions)
        
        let sortedTransactions = groupByDateTransactions.sorted(by: {$0.key > $1.key })
        
        let _ = sortedTransactions.map { key,value in
            let value = value.sorted(by: { $0.isPending && !$1.isPending })
            cellViewModel.append(TransactionDateHeaderCellViewModel(effectiveDate: key))
            cellViewModel.append(contentsOf: value.map{(TransactionCellViewModel(transaction: $0))})
        }
        return cellViewModel
    }
    
    private func groupby(dateComponents: Set<Calendar.Component>, allTransactions: [Transaction]) -> [Date: [Transaction]] {
        let groupDic = Dictionary(grouping: allTransactions) { (transaction) -> Date in
            let dateComponents = Calendar.current.dateComponents([.day, .year, .month], from: (transaction.effectiveDate)!)
            return Calendar.current.date(from: dateComponents) ?? Date()
        }
        return groupDic
    }


    func numberOfRows(_ section: Int) -> Int {
        dataSource?.rows.count ?? 0
    }
    
    
    func cellForRow(index: IndexPath) -> TransactionViewRowDisplayable? {
        var cellViewModel: TransactionViewRowDisplayable?
        cellViewModel = dataSource?.rows[index.row]
        return cellViewModel
    }

}
