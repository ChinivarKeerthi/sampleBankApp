//
//  UITableViewExtensions.swift
//  CommBankAssignmentSkeleton
//
//  Created by Keerthi Chinivar on 12/02/22.
//

import Foundation
import UIKit

protocol Reusable {
  static var reuseIdentifier: String { get }
  static var nib: UINib? { get }
}

extension Reusable {
    static var reuseIdentifier: String { return String(describing: self) }
    static var nib: UINib? {
        return UINib(nibName: String(describing: self), bundle: .main)
    }
}

extension UITableViewCell: Reusable { }
extension UITableViewHeaderFooterView: Reusable { }


extension UITableView {
    func registerNibReusableCell<T: UITableViewCell>(cellType: T.Type) {
        register(cellType.nib, forCellReuseIdentifier: cellType.reuseIdentifier)
    }
    
    func registerReusableCell<T: UITableViewCell>(cellType: T.Type) {
        register(cellType.self, forCellReuseIdentifier: cellType.reuseIdentifier)
    }
    
}

// MARK: UITableView Extension
public extension UITableView {
    
    func dequeueReusableCell<T: UITableViewCell>(withClass name: T.Type, for indexPath: IndexPath) -> T {
        guard let cell = dequeueReusableCell(withIdentifier: String(describing: name), for: indexPath) as? T else {
            fatalError("UITableViewCell not found with identifier \(String(describing: name))")
        }
        return cell
    }

}


