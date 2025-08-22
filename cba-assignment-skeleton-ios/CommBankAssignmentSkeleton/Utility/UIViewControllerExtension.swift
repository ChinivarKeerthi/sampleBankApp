//
//  UIViewControllerExtension.swift
//  CommBankAssignmentSkeleton
//
//  Created by Keerthi Chinivar on 11/01/23.
//

import Foundation
import UIKit


extension UIViewController {
    
    func presentNoInternetAlert() {
        presentAlertWith(alertInfo: AlertInfo.noInternet())
    }
    
    func presentAlertWith(title: String, message: String, options: String..., completion: ((Int) -> Void)? = nil) {
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        for (index, option) in options.enumerated() {
            alertController.addAction(UIAlertAction.init(title: option, style: .default, handler: { (_) in
                completion?(index)
            }))
            
        }
        present(alertController, animated: true, completion: nil)
    }
    
    func presentAlertWith(alertInfo: AlertInfo) {
        let alertController = UIAlertController(title: alertInfo.title, message: alertInfo.message, preferredStyle: .alert)
        
        for option in alertInfo.options ??  [] {
            let alertAction = UIAlertAction(title: option.title, style: option.style, handler: { _ in
                option.completion?()
            })
            alertController.addAction(alertAction)
        }
        present(alertController, animated: true, completion: nil)
    }
    
    func topMostViewController() -> UIViewController {
        if let navigation = self as? UINavigationController {
            return navigation.visibleViewController?.topMostViewController() ?? navigation
        }
        
        if let presented = self.presentedViewController {
            return presented.topMostViewController()
        }
        
        return self
    }

}
