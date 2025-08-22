//
//  ManufactureViewController+State.swift
//  carselection
//
//  Created by Keerthi Chinivar on 14/02/22.
//

import Foundation
import UIKit

enum CBATransactionViewState {
    case showIndicator
    case hideIndicator
    case reloadTableViewData
    case updateHeaderView(_ viewModel: TransactionViewSectionDisplayable)
    case showError(_ error: NetworkError)
    case presntAlert(_ title: String, _ msg: String)
}

protocol CBATransactionViewDeleagate: AnyObject {
    func handledTransactionViewState(_ state: CBATransactionViewState)
}

extension CBATransactionController: CBATransactionViewDeleagate {
    func handledTransactionViewState(_ state: CBATransactionViewState) {
        switch state {
        case .showIndicator:
            progressView.showProgressView(UIApplication.shared.windows.filter {$0.isKeyWindow}.first ?? view)
        case .hideIndicator:
            progressView.hideProgressView()
        case .reloadTableViewData:
            tableView.reloadData()
        case .updateHeaderView(let viewModel):
            if let viewModel = viewModel as? AccountDetailHeaderCellViewModel {
                tableHeader.cellViewModel  = viewModel
            }
            tableView.tableHeaderView = tableHeader
            tableView.layoutIfNeeded()
        case .showError(let error):
            presentAlertWith(title: "Error", message: error.localizedDescription, options: "OK", completion: nil)
        case .presntAlert(let title, let msg):
            presentAlertWith(alertInfo: AlertInfo(title: title, message: msg, options: [AlertDetails(title: "OK", style: .default, completion: nil)]))
        }
    }
}
