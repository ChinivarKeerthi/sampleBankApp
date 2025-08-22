//
//  NetworkManager.swift
//  CommBankAssignmentSkeleton
//
//  Created by Keerthi Chinivar on 11/01/23.
//

import Foundation

protocol NetworkManagable {
    func sendRequest<T: Decodable>(fromURLString urlString: String, expecting: T.Type,
                                   completion: @escaping (Result<T, NetworkError>) -> Void)

}


class NetworkManager: NetworkManagable {
    
    let decoder: DecodeManagable
    let requestHandler: ServiceRequestManagable
    
    init(decoder: DecodeManagable = DecodingHandler(), requestHandler: ServiceRequestManagable = ServiceRequestHandler()) {
        self.decoder = decoder
        self.requestHandler = requestHandler
    }
    
    func sendRequest<T: Decodable>(fromURLString urlString: String, expecting: T.Type,
                                   completion: @escaping (Result<T, NetworkError>) -> Void) {
        requestHandler.sendRequest(fromURLString: urlString) { [weak self] result in
            switch result {
            case .success(let data):
                self?.decoder.decode(fromData: data, expecting: expecting, completionHandler: completion)
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
}


protocol LocalStoreManagable {
    func loadJsonFromFile<T: Decodable>(name fileName: String, expecting: T.Type,
                                        completion: (Result<T, NetworkError>) -> Void)
}



class LocalStoreHandler: LocalStoreManagable {
    
    let decoder: DecodeManagable
    
    init(decoder: DecodeManagable = DecodingHandler()) {
        self.decoder = decoder
    }
    
    func loadJsonFromFile<T: Decodable>(name fileName: String, expecting: T.Type,
                                        completion: (Result<T, NetworkError>) -> Void) {
        
        do {
            if let bundlePath = Bundle.main.path(forResource: fileName,
                                                 ofType: "json"),
               let jsonData = try String(contentsOfFile: bundlePath).data(using: .utf8) {
                decoder.decode(fromData: jsonData, expecting: expecting, completionHandler: completion)
            }
        } catch {
            completion(.failure(.other(error: error)))
        }
    }
}



