//
//  SummaryHeaderView.swift
//  HoldingApp
//
//  Created by Balika Dhaygude on 27/11/25.
//

import Foundation
import UIKit

final class SummaryFooterView: UIView {
    let titleLabel = UILabel()
    let arrow = UIImageView(image: UIImage(systemName: "chevron.down"))
    let currentValueLabel = UILabel()
    let totalInvestmentLabel = UILabel()
    let todaysPNLLabel = UILabel()
    let totalPNLLabel = UILabel()
    private let stack = UIStackView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .systemGray6
        layer.cornerRadius = 12

        titleLabel.text = "Portfolio Summary"
        titleLabel.font = .boldSystemFont(ofSize: 18)
        titleLabel.textColor = .label

        arrow.tintColor = .label
        arrow.contentMode = .scaleAspectFit
        arrow.setContentHuggingPriority(.required, for: .horizontal)
        arrow.translatesAutoresizingMaskIntoConstraints = false
        arrow.widthAnchor.constraint(equalToConstant: 20).isActive = true
        arrow.heightAnchor.constraint(equalToConstant: 20).isActive = true

        let header = UIStackView(arrangedSubviews: [titleLabel, arrow])
        header.axis = .horizontal
        header.alignment = .center
        header.distribution = .equalSpacing

        [currentValueLabel, totalInvestmentLabel, todaysPNLLabel, totalPNLLabel].forEach {
            $0.font = .systemFont(ofSize: 16, weight: .medium)
            $0.textColor = .label
        }

        stack.axis = .vertical
        stack.spacing = 8
        stack.addArrangedSubview(currentValueLabel)
        stack.addArrangedSubview(totalInvestmentLabel)
        stack.addArrangedSubview(todaysPNLLabel)
        stack.addArrangedSubview(totalPNLLabel)

        let container = UIStackView(arrangedSubviews: [header, stack])
        container.axis = .vertical
        container.spacing = 12
        container.translatesAutoresizingMaskIntoConstraints = false
        addSubview(container)

        NSLayoutConstraint.activate([
            container.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            container.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            container.topAnchor.constraint(equalTo: topAnchor, constant: 12),
            container.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -12)
        ])
    }

    func bind(vm: HoldingsViewModel) {
        currentValueLabel.text = "Current value: ₹\(vm.currentValue.currency)"
        totalInvestmentLabel.text = "Total investment: ₹\(vm.totalInvestment.currency)"
        todaysPNLLabel.attributedText = vm.todaysPNL.pnlText(prefix: "Today's PNL: ")
        totalPNLLabel.attributedText = vm.totalPNL.pnlText(prefix: "Total PNL: ")
    }

    required init?(coder: NSCoder) { fatalError() }
}
