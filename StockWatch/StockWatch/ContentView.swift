//
//  ContentView.swift
//  StockWatch
//
//  Created by Shaw Errr on 12/2/26.
//


import SwiftUI

struct ContentView: View {

    let stockService = StockService()
    let storage = WatchlistStorage()

    @State private var stocks: [Stock] = []
    @State private var isLoading = false
    @State private var errorMessage = ""

    var body: some View {

        NavigationStack {

            List {
                
                Text("\(stocks.count) \(stocks.count == 1 ? "stock" : "stocks") in your watchlist")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                if isLoading {
                    ProgressView("Updating prices...")
                }

                if stocks.isEmpty && !isLoading {
                    VStack(spacing: 8) {

                        Text("Your watchlist is empty")
                            .font(.headline)

                        Text("Tap + to add a stock.")
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                }

                ForEach(stocks) { stock in

                    NavigationLink {
                        StockDetailView(stock: stock)
                    } label: {

                        HStack {

                            VStack(alignment: .leading) {

                                Text(stock.symbol)
                                    .font(.headline)

                                Text(stock.name)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()

                            VStack(alignment: .trailing) {

                                Text(stock.price, format: .currency(code: "USD"))
                                    .font(.headline)

                                Text(String(format: "%+.2f%%", stock.percentChange))
                                    .foregroundStyle(
                                        stock.percentChange >= 0
                                        ? Color.green : Color.red
                                    )
                            }
                        }
                        .padding(.vertical, 6)
                    }
                }
                .onDelete { offsets in
                    stocks.remove(atOffsets: offsets)
                    storage.saveStocks(stocks)
                }

                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundStyle(.red)
                }
            }
            .navigationTitle("StockWatch")
            .toolbar {

                ToolbarItem(placement: .topBarLeading) {

                    Button {
                        refreshStocks()
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                    .disabled(isLoading || stocks.isEmpty)
                }

                ToolbarItem(placement: .topBarTrailing) {

                    NavigationLink {

                        StockSearchView { stock in

                            if !stocks.contains(where: {
                                $0.symbol == stock.symbol
                            }) {
                                stocks.append(stock)
                                storage.saveStocks(stocks)
                            }
                        }

                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
        }
        .onAppear {
            stocks = storage.loadStocks()
        }
    }

    private func refreshStocks() {

        guard !stocks.isEmpty else {
            return
        }

        isLoading = true
        errorMessage = ""

        let symbols = stocks.map { $0.symbol }
        var remaining = symbols.count

        for symbol in symbols {

            stockService.fetchStock(symbol: symbol) { stock in

                DispatchQueue.main.async {

                    if let stock = stock {

                        if let index = stocks.firstIndex(where: {
                            $0.symbol == stock.symbol
                        }) {
                            stocks[index] = stock
                        }

                    } else {
                        errorMessage = "Some stock prices could not be updated."
                    }

                    remaining -= 1

                    if remaining == 0 {
                        storage.saveStocks(stocks)
                        isLoading = false
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
