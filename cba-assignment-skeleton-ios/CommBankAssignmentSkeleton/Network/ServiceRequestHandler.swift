//
//  ServiceRequestHandler.swift
//  CommBankAssignmentSkeleton
//
//  Created by Keerthi Chinivar on 12/01/23.
//

import Foundation
protocol ServiceRequestManagable {
    func sendRequest(fromURLString urlString: String,
                     completion: @escaping (Result<Data, NetworkError>) -> Void)
}

class ServiceRequestHandler: ServiceRequestManagable {
    
    func sendRequest(fromURLString urlString: String,
                     completion: @escaping (Result<Data, NetworkError>) -> Void) {
        if let url = URL(string: urlString) {
            let req = URLRequest(url: url)
            let urlSession = URLSession(configuration: .default).dataTask(with: req) { data, resp, error in
                if let error = error {
                    completion(.failure(.other(error: error)))
                }
                if let data = data {
                    completion(.success(data))
                }
            }
            urlSession.resume()
        }
    }
}
