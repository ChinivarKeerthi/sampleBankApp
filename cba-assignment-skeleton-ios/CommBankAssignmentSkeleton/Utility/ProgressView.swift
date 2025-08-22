//
//  ProgressView.swift
//  CommBankAssignmentSkeleton
//
//  Created by Keerthi Chinivar on 12/02/22.
//

import Foundation
import UIKit

open class ProgressView: NSObject {

    var overlayView = UIView()
    
    var activityIndicator = UIActivityIndicatorView(style: .medium)
    
    open func showProgressView(_ view: UIView = UIWindow(frame: UIScreen.main.bounds)) {
        addProgressIndicator(to: view)
    }
    
    open func showProgressView(_ view: UIView = UIWindow(frame: UIScreen.main.bounds), notifyAccessibility: Bool = true) {
        addProgressIndicator(to: view)
    }
    
    open func hideProgressView() {
        DispatchQueue.main.async { [weak self] in
            self?.activityIndicator.stopAnimating()
            self?.overlayView.removeFromSuperview()
        }
    }
}

//MARK: Private Methods
extension ProgressView {
    private func addProgressIndicator(to view: UIView) {
        overlayView.backgroundColor = UIColor.gray.withAlphaComponent(0.4)
        overlayView.addSubview(activityIndicator)
        // add constraints to keep it at center
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        activityIndicator.centerXAnchor.constraint(equalTo: overlayView.centerXAnchor).isActive = true
        activityIndicator.centerYAnchor.constraint(equalTo: overlayView.centerYAnchor).isActive = true
        view.addSubview(overlayView)
        
        // add constraints to attach to boundaries
        overlayView.translatesAutoresizingMaskIntoConstraints = false
        overlayView.topAnchor.constraint(equalTo: view.topAnchor).isActive = true
        overlayView.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        overlayView.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
        overlayView.bottomAnchor.constraint(equalTo: view.bottomAnchor).isActive = true
        overlayView.leadingAnchor.constraint(equalTo: view.leadingAnchor).isActive = true
        overlayView.trailingAnchor.constraint(equalTo: view.trailingAnchor).isActive = true
        
        activityIndicator.startAnimating()
    }
    
}
