//
//  HoldingAppTests.swift
//  HoldingAppTests
//
//  Created by Balika Dhaygude on 27/11/25.
//

import Testing
@testable import BalikaDhaygudeTask

struct BalikaDhaygudeTaskTests {

    @Test func testCurrentValueCalculation() async throws {
        let vm = HoldingsViewModel()
        vm.holdings = [
            Holding(symbol: "TEST", quantity: 10, ltp: 50, avgPrice: 40, close: 45)
        ]
        #expect(vm.currentValue == 500) // 10 * 50
    }

    @Test func testTotalInvestmentCalculation() async throws {
        let vm = HoldingsViewModel()
        vm.holdings = [
            Holding(symbol: "TEST", quantity: 10, ltp: 50, avgPrice: 40, close: 45)
        ]
        #expect(vm.totalInvestment == 400) // 10 * 40
    }

    @Test func testTotalPNLCalculation() async throws {
        let vm = HoldingsViewModel()
        vm.holdings = [
            Holding(symbol: "TEST", quantity: 10, ltp: 50, avgPrice: 40, close: 45)
        ]
        #expect(vm.totalPNL == 100) // 500 - 400
    }

    @Test func testTodaysPNLCalculation() async throws {
        let vm = HoldingsViewModel()
        vm.holdings = [
            Holding(symbol: "TEST", quantity: 10, ltp: 50, avgPrice: 40, close: 45)
        ]
        #expect(vm.todaysPNL == -50) // (45 - 50) * 10
    }

}
