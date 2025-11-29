//
//  Double+Formatting.swift
//  HoldingApp
//
//  Created by Balika Dhaygude on 27/11/25.
//

import Foundation
import UIKit

extension Double {
    var currency: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = "₹"
        formatter.maximumFractionDigits = 2
        return formatter.string(from: NSNumber(value: self)) ?? "\(self)"
    }

    func pnlText(prefix: String) -> NSAttributedString {
        let value = self.currency
        let color: UIColor = self >= 0 ? .systemGreen : .systemRed
        return NSAttributedString(string: "\(prefix)\(value)", attributes: [.foregroundColor: color])
    }
}
