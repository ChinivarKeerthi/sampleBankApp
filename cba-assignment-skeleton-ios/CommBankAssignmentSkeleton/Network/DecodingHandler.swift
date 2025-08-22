//
//  DecodingHandler.swift
//  CommBankAssignmentSkeleton
//
//  Created by Keerthi Chinivar on 12/01/23.
//

import Foundation

protocol DecodeManagable {
    func decode<T: Decodable>(fromData data: Data, expecting: T.Type, completionHandler: (Result<T, NetworkError>) -> Void)
}

final class DecodingHandler: DecodeManagable {
    func decode<T: Decodable>(fromData data: Data, expecting: T.Type, completionHandler: (Result<T, NetworkError>) -> Void) {
        
        do {
            // Parse data
            let responseModel = try JSONDecoder().decode(expecting, from: data)
            completionHandler(.success(responseModel))
        } catch DecodingError.keyNotFound(let key, let context) {
            // Missing key
            let message = "Failed to decode the response due to missing key: \(key.stringValue). \(context.debugDescription)"
            let parseError = NetworkError.unableToDecode(message)
            completionHandler(.failure(parseError))
        } catch DecodingError.valueNotFound(_, let context) {
            // Missing value
            let message = "Failed to decode the response due to missing value for a non-optional property. \(context.debugDescription) \(context.codingPath)"
            let parseError = NetworkError.unableToDecode(message)
            completionHandler(.failure(parseError))
        } catch DecodingError.typeMismatch(let type, let context) {
            // Type mismatch
            let message = "Failed to decode the response due to type mismatch (\(type)). \(context.debugDescription)"
            let parseError = NetworkError.unableToDecode(message)
            completionHandler(.failure(parseError))
        } catch DecodingError.dataCorrupted(let context) {
            // Corrupted data
            let message = "Failed to decode the response. \(context.debugDescription)"
            let parseError = NetworkError.unableToDecode(message)
            completionHandler(.failure(parseError))
        } catch {
            // Parsing failed
            let payload = String(data: data, encoding: .utf8)
            debugPrint("Failed to decode response: \(String(describing: payload))")
            let parseError = NetworkError.unableToDecode(error.localizedDescription)
            completionHandler(.failure(parseError))
        }
    }
}
