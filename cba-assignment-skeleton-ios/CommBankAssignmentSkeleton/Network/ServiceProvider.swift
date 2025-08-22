//
//  ServiceProvider.swift
//  CommBankAssignmentSkeleton
//
//  Created by Keerthi Chinivar on 11/01/23.
//

import Foundation

protocol ServiceProviderManagable {
    func retreiveAccountDetails(success: @escaping ((AccountDetail) -> Void), failure: @escaping ((NetworkError) -> Void))
}

final class ServiceProvider: ServiceProviderManagable {
    private let newtworkManager: NetworkManagable
    
    init(newtworkManager: NetworkManagable) {
        self.newtworkManager = newtworkManager
    }
    
    func retreiveAccountDetails(success: @escaping ((AccountDetail) -> Void), failure: @escaping ((NetworkError) -> Void)) {
        newtworkManager.sendRequest(fromURLString: Constants.ApiConstant.transactionsUrl, expecting: AccountDetail.self) { result in
            switch result {
            case .success( let detail):
                success(detail)
            case .failure(let error):
                failure(error)
            }
        }
    }
}


final class DatabaseHandler: ServiceProviderManagable {
    
    private let localStoreManager: LocalStoreManagable
    
    init(localStoreManager: LocalStoreManagable) {
        self.localStoreManager = localStoreManager
    }
    
    func retreiveAccountDetails(success: @escaping ((AccountDetail) -> Void), failure: @escaping ((NetworkError) -> Void)) {
        localStoreManager.loadJsonFromFile(name: "Sample", expecting: AccountDetail.self) { result in
            switch result {
            case .success( let detail):
                success(detail)
            case .failure(let error):
                failure(error)
            }
        }
    }
}
