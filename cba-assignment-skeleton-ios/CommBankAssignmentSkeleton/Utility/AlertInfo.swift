//
//  AlertInfo.swift
//  CommBankAssignmentSkeleton
//
//  Created by Keerthi Chinivar on 11/01/23.
//

import Foundation
import UIKit

struct AlertInfo {
    
    var title: String?
    var message: String?
    var options: [AlertDetails]?
    
    static func noInternet() -> Self {
        
        let okayOption = AlertDetails(title: "OK",
                                      completion: nil)
        
        let noInternetAlert = AlertInfo(title: "No Internet Connection",
                                        message: "Please check your network connection and try again.",
                                        options: [okayOption])
        
        return noInternetAlert
    }
    
    func presentAlert(_ controller: UIViewController?) {
        var presentingController = controller
        if controller == nil {
            presentingController = UIApplication.shared.windows.filter {$0.isKeyWindow}.first?.rootViewController?.topMostViewController()
        }
        presentingController?.presentAlertWith(alertInfo: self)
    }
}

struct AlertDetails {
    var title: String?
    var style: UIAlertAction.Style = .default
    var completion: (() -> Void)?
}
