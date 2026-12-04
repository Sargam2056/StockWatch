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

    let stockService = StockService()

    @State private var symbol = ""
    @State private var searchResult: Stock?
    @State private var errorMessage = ""
    @State private var isLoading = false

    var body: some View {

        VStack(spacing: 16) {

            TextField("Enter stock symbol", text: $symbol)
                .textFieldStyle(.roundedBorder)
                .textInputAutocapitalization(.characters)
                .autocorrectionDisabled()

            Button("Search") {
                searchStock()
            }
            .buttonStyle(.borderedProminent)
            .disabled(isLoading)

            if isLoading {
                ProgressView("Searching...")
            }

            if let stock = searchResult {

                Text(stock.symbol)
                    .font(.headline)

                Text(stock.name)

                Text(stock.price, format: .currency(code: "USD"))
                    .font(.title)

                Text(String(format: "%+.2f%%", stock.percentChange))
                    .foregroundStyle(
                        stock.percentChange >= 0
                        ? Color.green : Color.red
                    )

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

        let ticker = symbol.trimmingCharacters(
            in: .whitespacesAndNewlines
        ).uppercased()

        guard !ticker.isEmpty else {
            errorMessage = "Please enter a stock symbol."
            return
        }

        isLoading = true

        stockService.fetchStock(symbol: ticker) { stock in

            DispatchQueue.main.async {

                isLoading = false

                if let stock = stock {
                    searchResult = stock
                } else {
                    errorMessage = "Unable to retrieve stock. Check the symbol or your connection."
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        StockSearchView { stock in
            print(stock.symbol)
        }
    }
}
