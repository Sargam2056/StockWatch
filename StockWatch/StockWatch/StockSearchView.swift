//
//  StockSearchView.swift
//  StockWatch
//
//  Created by Shaw Errr on 12/2/26.
//

import SwiftUI

struct StockSearchView: View {
    @Environment(\.dismiss) private var dismiss
    let onAddStock: (Stock) -> Void
    
    @State private var symbol = ""
    @State private var searchResult: Stock?
    @State private var errorMessage = ""

    let availableStocks: [Stock] = [
        Stock(symbol: "META", name: "Meta Platforms",
              price: 650.00, percentChange: 1.25,
              open: 642.00, high: 655.00,
              low: 640.00, previousClose: 641.98),

        Stock(symbol: "TSLA", name: "Tesla Inc.",
              price: 350.00, percentChange: -1.50,
              open: 355.00, high: 358.00,
              low: 348.00, previousClose: 355.33)
    ]

    var body: some View {
        VStack {
            TextField("Enter stock symbol", text: $symbol)
                .textFieldStyle(.roundedBorder)
                .textInputAutocapitalization(.characters)

            Button("Search") {
                searchStock()
            }
            .buttonStyle(.borderedProminent)

            if let stock = searchResult {
                Text(stock.symbol)
                    .font(.headline)

                Text(stock.name)

                Text(stock.price, format: .currency(code: "USD"))

                Button("Add to Watchlist") {
                    onAddStock(stock)
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
            }

            Text(errorMessage)
                .foregroundStyle(.red)

            Spacer()
        }
        .padding()
        .navigationTitle("Add Stock")
    }

    private func searchStock() {
        searchResult = nil
        errorMessage = ""

        for stock in availableStocks {
            if stock.symbol == symbol.uppercased() {
                searchResult = stock
                return
            }
        }

        errorMessage = "Stock not found."
    }
}

#Preview {
    NavigationStack {
        StockSearchView { stock in
            print(stock.symbol)
        }
    }
}
