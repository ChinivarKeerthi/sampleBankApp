//  Copyright (c) 2022 Commonwealth Bank. All rights reserved.

import Foundation
import UIKit

enum Constants {
    enum ApiConstant {
        //Api endpoint to get the the transaction response
        static let transactionsUrl = "https://www.dropbox.com/s/tewg9b71x0wrou9/data.json?dl=1"
    }
    enum StringConstant {
        static let available_funds = "Available Funds"

        static let available_balance = "Available Balance"
        
        static let accountDetails = "Account Details"
        
        static let empty = ""
        
        static let pendingText = "<b>PENDING:</b> "
        
        static let daysAgo = "Days Ago"
    }
}


extension String {
    public var convertHtmlToNSAttributedString: NSAttributedString? {
        guard let data = data(using: .utf8) else {
            return nil
        }
        do {
            return try NSAttributedString(data: data,options: [.documentType: NSAttributedString.DocumentType.html,.characterEncoding: String.Encoding.utf8.rawValue], documentAttributes: nil)
        }
        catch {
            print(error.localizedDescription)
            return nil
        }
    }

    public func convertHtmlToAttributedStringWithCSS(font: UIFont? , csscolor: String) -> NSAttributedString? {
        guard let font = font else {
            return convertHtmlToNSAttributedString
        }
        let modifiedString = "<style>body{font-family: '\(font.fontName)'; font-size:\(font.pointSize)px; color: \(csscolor); }</style>\(self)";
        guard let data = modifiedString.data(using: .utf8) else {
            return nil
        }
        do {
            return try NSAttributedString(data: data, options: [.documentType: NSAttributedString.DocumentType.html, .characterEncoding: String.Encoding.utf8.rawValue], documentAttributes: nil)
        }
        catch {
            print(error)
            return nil
        }
    }
}



extension Double {
    var formattedAsLocalCurrency: String {
        let currencyFormatter = NumberFormatter()
        currencyFormatter.usesGroupingSeparator = true
        currencyFormatter.numberStyle = .currency
        currencyFormatter.locale = Locale.current
        return currencyFormatter.string(from: NSNumber(value: self))!
    }
}

protocol DateFormatterProtocol {
    static func `for`(format: String) -> DateFormatter
}



extension DateFormatter: DateFormatterProtocol {
    static func `for`(format: String) -> DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        formatter.calendar = Calendar(identifier: .iso8601)
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter
    }
}
