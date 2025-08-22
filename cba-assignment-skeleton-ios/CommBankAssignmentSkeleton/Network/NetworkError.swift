//
//  NetworkError.swift
//  CommBankAssignmentSkeleton
//
//  Created by Keerthi Chinivar on 12/01/23.
//

import Foundation

enum NetworkError: Error {
    case timeout
    case unsupportedUrlScheme
    case unableToConstructRequest
    case unableToDecode(_ message: String)
    case unexpectedBehavior(_ message: String)
    case other(error: Error)
}

extension NetworkError: Equatable {
    public static func == (lhs: NetworkError, rhs: NetworkError) -> Bool {
        switch (lhs, rhs) {
        case (.timeout, .timeout), (.unsupportedUrlScheme, .unsupportedUrlScheme), (.unableToConstructRequest, .unableToConstructRequest):
            return true
        case let (.unexpectedBehavior(message1), .unexpectedBehavior(message2)):
            return message1 == message2
        case let (.unableToDecode(message1), .unableToDecode(message2)):
            return message1 == message2
        default:
            return false
        }
    }
}
