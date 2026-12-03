//
//  Stock.swift
//  StockWatch
//
//  Created by Shaw Errr on 12/2/26.
//

import Foundation
struct Stock: Identifiable, Codable {
    let symbol: String
    let name: String
    let price: Double
    let percentChange: Double
    let open: Double
    let high: Double
    let low: Double
    let previousClose: Double

    var id: String {
        symbol
    }
}
