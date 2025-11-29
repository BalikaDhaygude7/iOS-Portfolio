//
//   HoldingModel.swift
//  HoldingApp
//
//  Created by Balika Dhaygude on 27/11/25.
//

import Foundation

struct HoldingResponse: Codable {
    let data: HoldingData
}

struct HoldingData: Codable {
    let userHolding: [Holding]
}

struct Holding: Codable {
    let symbol: String
    let quantity: Double
    let ltp: Double
    let avgPrice: Double
    let close: Double
}
