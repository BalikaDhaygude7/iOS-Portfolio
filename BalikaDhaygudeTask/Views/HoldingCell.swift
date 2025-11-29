//
//  HoldingCell.swift
//  HoldingApp
//
//  Created by Balika Dhaygude on 27/11/25.
//

import Foundation
import UIKit

final class HoldingCell: UITableViewCell {
    let symbolLabel = UILabel()
    let quantityLabel = UILabel()
    let ltpLabel = UILabel()
    let pnlLabel = UILabel()
    let arrowImage = UIImageView()
    let pnlStackView = UIStackView()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        symbolLabel.font = .boldSystemFont(ofSize: 16)
        quantityLabel.font = .systemFont(ofSize: 14)
        ltpLabel.font = .systemFont(ofSize: 14)
        pnlLabel.font = .systemFont(ofSize: 14)

        arrowImage.contentMode = .scaleAspectFit
        arrowImage.setContentHuggingPriority(.required, for: .horizontal)

        pnlStackView.axis = .horizontal
        pnlStackView.spacing = 4
        pnlStackView.alignment = .center
        pnlStackView.addArrangedSubview(arrowImage)
        pnlStackView.addArrangedSubview(pnlLabel)

        let left = UIStackView(arrangedSubviews: [symbolLabel])
        let right = UIStackView(arrangedSubviews: [quantityLabel, ltpLabel, pnlStackView])
        left.axis = .vertical
        right.axis = .vertical
        right.alignment = .trailing
        right.spacing = 4

        let row = UIStackView(arrangedSubviews: [left, right])
        row.axis = .horizontal
        row.distribution = .equalSpacing
        contentView.addSubview(row)
        row.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            row.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            row.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            row.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            row.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12)
        ])
    }

    func configure(_ holding: Holding) {
        symbolLabel.text = holding.symbol
        quantityLabel.text = "Qty: \(Int(holding.quantity))"
        ltpLabel.text = "LTP: ₹\(holding.ltp.formatted())"

        let pnl = (holding.ltp - holding.avgPrice) * holding.quantity
        let isProfit = pnl >= 0

        pnlLabel.text = "P&L: ₹\(abs(pnl).formatted())"
        pnlLabel.textColor = isProfit ? .systemGreen : .systemRed

        arrowImage.image = UIImage(systemName: isProfit ? "arrow.up.right" : "arrow.down.right")
        arrowImage.tintColor = isProfit ? .systemGreen : .systemRed
    }

    required init?(coder: NSCoder) { fatalError() }
}
