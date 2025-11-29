//
//  HoldingsViewModel.swift
//  HoldingApp
//
//  Created by Balika Dhaygude on 27/11/25.
//


import Foundation

final class HoldingsViewModel {
    private let service = APIService()
    var holdings: [Holding] = []
    var isExpanded = false

    func loadData(completion: @escaping () -> Void) {
        service.fetchHoldings { [weak self] result in
            switch result {
            case .success(let arr):
                self?.holdings = arr
                print("Holdings loaded:", arr)
            case .failure(let error):
                print("Error:", error)
                self?.holdings = []
            }
            completion()
        }
    }


    var currentValue: Double {
        holdings.reduce(0) { $0 + ($1.ltp * $1.quantity) }
    }
    var totalInvestment: Double {
        holdings.reduce(0) { $0 + ($1.avgPrice * $1.quantity) }
    }
    var totalPNL: Double { currentValue - totalInvestment }
    var todaysPNL: Double {
        holdings.reduce(0) { $0 + (($1.close - $1.ltp) * $1.quantity) }
    }
}
