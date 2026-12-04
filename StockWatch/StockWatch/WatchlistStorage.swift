//
//  WatchlistStorage.swift
//  StockWatch
//
//  Created by Shaw Errr on 12/3/26.
//

import Foundation

struct WatchlistStorage {

    private let storageKey = "savedWatchlist"

    func saveStocks(_ stocks: [Stock]) {

        if let data = try? JSONEncoder().encode(stocks) {

            UserDefaults.standard.set(
                data,
                forKey: storageKey
            )
        }
    }

    func loadStocks() -> [Stock] {

        guard let data = UserDefaults.standard.data(
            forKey: storageKey
        ) else {
            return []
        }

        guard let stocks = try? JSONDecoder().decode(
            [Stock].self,
            from: data
        ) else {
            return []
        }

        return stocks
    }
}
